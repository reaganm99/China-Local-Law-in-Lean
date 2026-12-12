import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第三十条（节选）　任何单位和个人不得实施下列影响村容村貌的行为：（一）随处便溺、随意抛弃杂物、随意倾倒生活污水；（二）随意倾倒、堆放、丢弃、遗撒畜禽粪污；（三）随处张贴和喷涂广告；（四）在村屯内的公共区域乱堆乱放农作物秸秆、柴草、杂物；（五）乱停乱放车辆、农用机械；（六）私搭乱建生产生活用房和畜禽养殖棚圈；（七）侵占、损毁公共绿地、广场、道路及其配套设施；（八）其他影响村容村貌的行为。
清单禁止适用
-/
def check_b3804afb5945_30 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列影响村容村貌的行为：", ["随处便溺、随意抛弃杂物、随意倾倒生活污水", "随意倾倒、堆放、丢弃、遗撒畜禽粪污", "随处张贴和喷涂广告", "在村屯内的公共区域乱堆乱放农作物秸秆、柴草、杂物", "乱停乱放车辆、农用机械", "私搭乱建生产生活用房和畜禽养殖棚圈", "侵占、损毁公共绿地、广场、道路及其配套设施", "其他影响村容村貌的行为"]⟩
theorem rule_b3804afb5945_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3804afb5945_30.items[k]? = some s) (a : eligible e s) :
    review check_b3804afb5945_30 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b3804afb5945_30 e k s h a
example : tests check_b3804afb5945_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十九条（节选）　新建建筑配套供热设施的设计应当达到下列要求：（一）与供热负荷相适应；（二）符合国家、省制定的建筑节能要求和供热系统节能标准；（三）实行分户控制。
清单义务适用
-/
def check_8899824e13c3_19 : Rule := ⟨.duty, "新建建筑配套供热设施的设计应当达到下列要求：", ["与供热负荷相适应", "符合国家、省制定的建筑节能要求和供热系统节能标准", "实行分户控制"]⟩
theorem rule_8899824e13c3_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_8899824e13c3_19.items[k]? = some s) (a : eligible e s) :
    review check_8899824e13c3_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8899824e13c3_19 e k s h a
example : tests check_8899824e13c3_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十九条（节选）　任何单位和个人不得实施下列破坏建筑外立面的行为：（一）擅自在建筑外立面开门开窗；（二）擅自在建筑外立面设置户外广告或者影响市容的非广告牌匾、标识、标语、电子显示屏（牌）、灯箱等设施；（三）擅自在建筑外立面涂写、刻画、张贴；（四）在主要街路两侧和重点地区临街建（构）筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容的物品；（五）其他破坏建筑外立面整洁、美观的行为。
清单禁止适用
-/
def check_6e7b49deac7d_19 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列破坏建筑外立面的行为：", ["擅自在建筑外立面开门开窗", "擅自在建筑外立面设置户外广告或者影响市容的非广告牌匾、标识、标语、电子显示屏（牌）、灯箱等设施", "擅自在建筑外立面涂写、刻画、张贴", "在主要街路两侧和重点地区临街建（构）筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容的物品", "其他破坏建筑外立面整洁、美观的行为"]⟩
theorem rule_6e7b49deac7d_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e7b49deac7d_19.items[k]? = some s) (a : eligible e s) :
    review check_6e7b49deac7d_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6e7b49deac7d_19 e k s h a
example : tests check_6e7b49deac7d_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十四条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物应当投放至可回收物收集容器，或者交售给再生资源回收站点、回收人员；（二）有害垃圾应当在采取防止破损或者渗漏措施后投放至有害垃圾收集容器；（三）餐饮经营者、单位食堂等产生的餐厨垃圾，在渣水分离、油水分离后投放至厨余垃圾收集容器，产生的废弃食用油脂应当单独分类并密闭存放；（四）居民家庭生活中产生的家庭厨余垃圾应当沥干水分后，投放至厨余垃圾收集容器；（五）其他垃圾应当投放至其他垃圾收集容器；（六）体积大、整体性强或者需要拆分再处理的大件垃圾，应当预约生活垃圾分类收集单位、再生资源回收经营者上门回收，或者投放至管理责任人指定的暂存点。
清单义务适用
-/
def check_1b2583f55ed4_14 : Rule := ⟨.duty, "生活垃圾分类投放应当符合以下规定：", ["可回收物应当投放至可回收物收集容器，或者交售给再生资源回收站点、回收人员", "有害垃圾应当在采取防止破损或者渗漏措施后投放至有害垃圾收集容器", "餐饮经营者、单位食堂等产生的餐厨垃圾，在渣水分离、油水分离后投放至厨余垃圾收集容器，产生的废弃食用油脂应当单独分类并密闭存放", "居民家庭生活中产生的家庭厨余垃圾应当沥干水分后，投放至厨余垃圾收集容器", "其他垃圾应当投放至其他垃圾收集容器", "体积大、整体性强或者需要拆分再处理的大件垃圾，应当预约生活垃圾分类收集单位、再生资源回收经营者上门回收，或者投放至管理责任人指定的暂存点"]⟩
theorem rule_1b2583f55ed4_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_1b2583f55ed4_14.items[k]? = some s) (a : eligible e s) :
    review check_1b2583f55ed4_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1b2583f55ed4_14 e k s h a
example : tests check_1b2583f55ed4_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十条（节选）　自本条例公布之日起一年内，市人民政府应当完成下列工作：（一）设立煤矿文化遗产保护标志、界线标志；（二）制作煤矿文化遗产保护标志说明；（三）建立煤矿文化遗产的记录档案。
清单义务适用
-/
def check_734a06b70d45_10 : Rule := ⟨.duty, "自本条例公布之日起一年内，市人民政府应当完成下列工作：", ["设立煤矿文化遗产保护标志、界线标志", "制作煤矿文化遗产保护标志说明", "建立煤矿文化遗产的记录档案"]⟩
theorem rule_734a06b70d45_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_734a06b70d45_10.items[k]? = some s) (a : eligible e s) :
    review check_734a06b70d45_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_734a06b70d45_10 e k s h a
example : tests check_734a06b70d45_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
