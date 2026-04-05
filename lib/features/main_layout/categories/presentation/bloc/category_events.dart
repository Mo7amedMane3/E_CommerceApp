abstract class CategoryEvents {}

class GetCategoriesEvents extends CategoryEvents {
  GetCategoriesEvents();
}

class ChangeSelectedIndex extends CategoryEvents {
  int index;

  ChangeSelectedIndex(this.index);
}


class GetSubCategoriesEvent extends CategoryEvents {
  GetSubCategoriesEvent();
}