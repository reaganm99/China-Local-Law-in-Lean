import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第五十六条（节选）　常务委员会法制工作机构负责地方性法规报批、公布和备案的具体工作。
直接负责事项
-/
def check_90be3d8a3bbb_56 : Rule := ⟨.direct, "常务委员会法制工作机构", "地方性法规报批、公布和备案的具体工作"⟩
theorem rule_90be3d8a3bbb_56 (x : Record) :
    assess check_90be3d8a3bbb_56 x = .missing ↔
      x.inScope check_90be3d8a3bbb_56.office check_90be3d8a3bbb_56.matter = .yes ∧
      allocation check_90be3d8a3bbb_56 x = .yes ∧ x.performed check_90be3d8a3bbb_56.office check_90be3d8a3bbb_56.matter = .no :=
  missing_iff _ _
example : tests check_90be3d8a3bbb_56 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十四条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当根据各自职责范围分别对有关地方性法规定期进行清理。
职责分工事项
-/
def check_90be3d8a3bbb_64 : Rule := ⟨.allocated, "市人民代表大会专门委员会、常务委员会工作机构", "分别对有关地方性法规定期进行清理"⟩
theorem rule_90be3d8a3bbb_64 (x : Record) :
    assess check_90be3d8a3bbb_64 x = .missing ↔
      x.inScope check_90be3d8a3bbb_64.office check_90be3d8a3bbb_64.matter = .yes ∧
      allocation check_90be3d8a3bbb_64 x = .yes ∧ x.performed check_90be3d8a3bbb_64.office check_90be3d8a3bbb_64.matter = .no :=
  missing_iff _ _
example : tests check_90be3d8a3bbb_64 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第六条（节选）　市市容环境卫生行政主管部门负责全市市容和环境卫生管理工作的组织、协调、指导、监督和考核。
直接负责事项
-/
def check_a084b2183d8e_6 : Rule := ⟨.direct, "市市容环境卫生行政主管部门", "全市市容和环境卫生管理工作的组织、协调、指导、监督和考核"⟩
theorem rule_a084b2183d8e_6 (x : Record) :
    assess check_a084b2183d8e_6 x = .missing ↔
      x.inScope check_a084b2183d8e_6.office check_a084b2183d8e_6.matter = .yes ∧
      allocation check_a084b2183d8e_6 x = .yes ∧ x.performed check_a084b2183d8e_6.office check_a084b2183d8e_6.matter = .no :=
  missing_iff _ _
example : tests check_a084b2183d8e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第六条（节选）　城市管理综合执法部门负责公共停车场、向社会开放的专用停车场以及人行道、公共场地的机动车停车管理工作。
直接负责事项
-/
def check_8f469c6285a3_6 : Rule := ⟨.direct, "城市管理综合执法部门", "公共停车场、向社会开放的专用停车场以及人行道、公共场地的机动车停车管理工作"⟩
theorem rule_8f469c6285a3_6 (x : Record) :
    assess check_8f469c6285a3_6 x = .missing ↔
      x.inScope check_8f469c6285a3_6.office check_8f469c6285a3_6.matter = .yes ∧
      allocation check_8f469c6285a3_6 x = .yes ∧ x.performed check_8f469c6285a3_6.office check_8f469c6285a3_6.matter = .no :=
  missing_iff _ _
example : tests check_8f469c6285a3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第五条（节选）　市城市绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_ef3f9f89286a_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_ef3f9f89286a_5 (x : Record) :
    assess check_ef3f9f89286a_5 x = .missing ↔
      x.inScope check_ef3f9f89286a_5.office check_ef3f9f89286a_5.matter = .yes ∧
      allocation check_ef3f9f89286a_5 x = .yes ∧ x.performed check_ef3f9f89286a_5.office check_ef3f9f89286a_5.matter = .no :=
  missing_iff _ _
example : tests check_ef3f9f89286a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第五条（节选）　市场监督管理、城市管理综合执法、公安、消防救援、林业和草原、生态环境等部门应当按照各自职责做好文明祭祀的相关工作。
职责分工事项
-/
def check_7f0e6b209e7f_5 : Rule := ⟨.allocated, "市场监督管理、城市管理综合执法、公安、消防救援、林业和草原、生态环境等部门", "做好文明祭祀的相关工作"⟩
theorem rule_7f0e6b209e7f_5 (x : Record) :
    assess check_7f0e6b209e7f_5 x = .missing ↔
      x.inScope check_7f0e6b209e7f_5.office check_7f0e6b209e7f_5.matter = .yes ∧
      allocation check_7f0e6b209e7f_5 x = .yes ∧ x.performed check_7f0e6b209e7f_5.office check_7f0e6b209e7f_5.matter = .no :=
  missing_iff _ _
example : tests check_7f0e6b209e7f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第四条（节选）　通信管理部门负责协调、督促基础电信运营企业加强电梯轿厢和井道综合信息通信网络覆盖。
直接负责事项
-/
def check_f9bdb0fbea7b_4 : Rule := ⟨.direct, "通信管理部门", "协调、督促基础电信运营企业加强电梯轿厢和井道综合信息通信网络覆盖"⟩
theorem rule_f9bdb0fbea7b_4 (x : Record) :
    assess check_f9bdb0fbea7b_4 x = .missing ↔
      x.inScope check_f9bdb0fbea7b_4.office check_f9bdb0fbea7b_4.matter = .yes ∧
      allocation check_f9bdb0fbea7b_4 x = .yes ∧ x.performed check_f9bdb0fbea7b_4.office check_f9bdb0fbea7b_4.matter = .no :=
  missing_iff _ _
example : tests check_f9bdb0fbea7b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
