<?php
require_once 'app/controllers/Core/Base.php';
require_once 'app/models/Productmedia.php';

class Controller_Productmedia extends Controller_Core_Base
{
    public function listAction()
    {
        $model = new Model_Productmedia();
        $data = $model->fetchAll();

        $this->renderTemplate('productmedia/list.phtml', [
            'data' => $data
        ]);
    }

    public function editAction()
    {
        $model = new Model_Productmedia();
        $id = $this->getRequest()->get('id');

        if ($id) {
            $model->load($id);
        }

        $this->renderTemplate('productmedia/edit.phtml', [
            'data' => $model
        ]);
    }

    public function saveAction()
    {
        $model = new Model_Productmedia();

        foreach ($_POST['productmedia'] as $key => $value) {
            $model->$key = $value;
        }

        $model->save();

        $this->redirect('list', 'productmedia');
    }

    public function deleteAction()
    {
        $id = $this->getRequest()->get('id');

        if ($id) {
            $model = new Model_Product();
            $model->load($id);
            $model->delete();    
        }

        $this->redirect('list', 'productmedia');
    }
}
