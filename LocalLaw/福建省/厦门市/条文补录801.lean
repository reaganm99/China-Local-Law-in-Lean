import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第五条（节选）　市人大常委会代表工作机构负责代表建议、批评和意见工作的统筹管理。
直接负责事项
-/
def check_f8b6c7fc22d6_5 : Rule := ⟨.direct, "市人大常委会代表工作机构", "代表建议、批评和意见工作的统筹管理"⟩
theorem rule_f8b6c7fc22d6_5 (x : Record) :
    assess check_f8b6c7fc22d6_5 x = .missing ↔
      x.inScope check_f8b6c7fc22d6_5.office check_f8b6c7fc22d6_5.matter = .yes ∧
      allocation check_f8b6c7fc22d6_5 x = .yes ∧ x.performed check_f8b6c7fc22d6_5.office check_f8b6c7fc22d6_5.matter = .no :=
  missing_iff _ _
example : tests check_f8b6c7fc22d6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第五条（节选）　市城乡规划主管部门负责全市城乡规划管理工作。
直接负责事项
-/
def check_480b70ef33e5_5 : Rule := ⟨.direct, "市城乡规划主管部门", "全市城乡规划管理工作"⟩
theorem rule_480b70ef33e5_5 (x : Record) :
    assess check_480b70ef33e5_5 x = .missing ↔
      x.inScope check_480b70ef33e5_5.office check_480b70ef33e5_5.matter = .yes ∧
      allocation check_480b70ef33e5_5 x = .yes ∧ x.performed check_480b70ef33e5_5.office check_480b70ef33e5_5.matter = .no :=
  missing_iff _ _
example : tests check_480b70ef33e5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四条（节选）　自然资源和规划、生态环境、卫生健康、市场监督管理、住房和建设、海洋、港口、海事、交通运输、城市管理行政执法等有关部门应当按照各自的职责，做好市容环境卫生管理工作。
职责分工事项
-/
def check_d60bbb56fa37_4 : Rule := ⟨.allocated, "自然资源和规划、生态环境、卫生健康、市场监督管理、住房和建设、海洋、港口、海事、交通运输、城市管理行政执法等有关部门", "做好市容环境卫生管理工作"⟩
theorem rule_d60bbb56fa37_4 (x : Record) :
    assess check_d60bbb56fa37_4 x = .missing ↔
      x.inScope check_d60bbb56fa37_4.office check_d60bbb56fa37_4.matter = .yes ∧
      allocation check_d60bbb56fa37_4 x = .yes ∧ x.performed check_d60bbb56fa37_4.office check_d60bbb56fa37_4.matter = .no :=
  missing_iff _ _
example : tests check_d60bbb56fa37_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十八条（节选）　市市政行政主管部门负责对养护、维修工程的质量进行监督、检查。
直接负责事项
-/
def check_18b1a9e58074_18 : Rule := ⟨.direct, "市市政行政主管部门", "对养护、维修工程的质量进行监督、检查"⟩
theorem rule_18b1a9e58074_18 (x : Record) :
    assess check_18b1a9e58074_18 x = .missing ↔
      x.inScope check_18b1a9e58074_18.office check_18b1a9e58074_18.matter = .yes ∧
      allocation check_18b1a9e58074_18 x = .yes ∧ x.performed check_18b1a9e58074_18.office check_18b1a9e58074_18.matter = .no :=
  missing_iff _ _
example : tests check_18b1a9e58074_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第四十条（节选）　市政行政主管部门负责城市防洪防海潮设施的建设、管理和维护。
直接负责事项
-/
def check_18b1a9e58074_40 : Rule := ⟨.direct, "市政行政主管部门", "城市防洪防海潮设施的建设、管理和维护"⟩
theorem rule_18b1a9e58074_40 (x : Record) :
    assess check_18b1a9e58074_40 x = .missing ↔
      x.inScope check_18b1a9e58074_40.office check_18b1a9e58074_40.matter = .yes ∧
      allocation check_18b1a9e58074_40 x = .yes ∧ x.performed check_18b1a9e58074_40.office check_18b1a9e58074_40.matter = .no :=
  missing_iff _ _
example : tests check_18b1a9e58074_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第四条（节选）　市民政部门负责本行政区域内最低生活保障工作的组织和实施。
直接负责事项
-/
def check_1ae0a8d58382_4 : Rule := ⟨.direct, "市民政部门", "本行政区域内最低生活保障工作的组织和实施"⟩
theorem rule_1ae0a8d58382_4 (x : Record) :
    assess check_1ae0a8d58382_4 x = .missing ↔
      x.inScope check_1ae0a8d58382_4.office check_1ae0a8d58382_4.matter = .yes ∧
      allocation check_1ae0a8d58382_4 x = .yes ∧ x.performed check_1ae0a8d58382_4.office check_1ae0a8d58382_4.matter = .no :=
  missing_iff _ _
example : tests check_1ae0a8d58382_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十二条（节选）　市海洋行政主管部门负责组织、协调海域的综合执法工作。
直接负责事项
-/
def check_f2cb1e6fbf80_22 : Rule := ⟨.direct, "市海洋行政主管部门", "组织、协调海域的综合执法工作"⟩
theorem rule_f2cb1e6fbf80_22 (x : Record) :
    assess check_f2cb1e6fbf80_22 x = .missing ↔
      x.inScope check_f2cb1e6fbf80_22.office check_f2cb1e6fbf80_22.matter = .yes ∧
      allocation check_f2cb1e6fbf80_22 x = .yes ∧ x.performed check_f2cb1e6fbf80_22.office check_f2cb1e6fbf80_22.matter = .no :=
  missing_iff _ _
example : tests check_f2cb1e6fbf80_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十四条（节选）　市容环境卫生主管部门负责海漂垃圾的打捞收集和转运处置。
直接负责事项
-/
def check_e3ad5a99602b_24 : Rule := ⟨.direct, "市容环境卫生主管部门", "海漂垃圾的打捞收集和转运处置"⟩
theorem rule_e3ad5a99602b_24 (x : Record) :
    assess check_e3ad5a99602b_24 x = .missing ↔
      x.inScope check_e3ad5a99602b_24.office check_e3ad5a99602b_24.matter = .yes ∧
      allocation check_e3ad5a99602b_24 x = .yes ∧ x.performed check_e3ad5a99602b_24.office check_e3ad5a99602b_24.matter = .no :=
  missing_iff _ _
example : tests check_e3ad5a99602b_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第三十条（节选）　其他行使海洋生态环境保护监督管理权的部门和机构按照各自职责开展海洋生态环境监测、监视。
职责分工事项
-/
def check_e3ad5a99602b_30 : Rule := ⟨.allocated, "其他行使海洋生态环境保护监督管理权的部门和机构", "开展海洋生态环境监测、监视"⟩
theorem rule_e3ad5a99602b_30 (x : Record) :
    assess check_e3ad5a99602b_30 x = .missing ↔
      x.inScope check_e3ad5a99602b_30.office check_e3ad5a99602b_30.matter = .yes ∧
      allocation check_e3ad5a99602b_30 x = .yes ∧ x.performed check_e3ad5a99602b_30.office check_e3ad5a99602b_30.matter = .no :=
  missing_iff _ _
example : tests check_e3ad5a99602b_30 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十九条（节选）　市生态环境主管部门派出机构负责辖区内排污许可证核发工作。
直接负责事项
-/
def check_993539fdd7ec_29 : Rule := ⟨.direct, "市生态环境主管部门派出机构", "辖区内排污许可证核发工作"⟩
theorem rule_993539fdd7ec_29 (x : Record) :
    assess check_993539fdd7ec_29 x = .missing ↔
      x.inScope check_993539fdd7ec_29.office check_993539fdd7ec_29.matter = .yes ∧
      allocation check_993539fdd7ec_29 x = .yes ∧ x.performed check_993539fdd7ec_29.office check_993539fdd7ec_29.matter = .no :=
  missing_iff _ _
example : tests check_993539fdd7ec_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第六条（节选）　其他有关行政管理部门在各自职责范围内做好社会保障性住房管理工作。
职责分工事项
-/
def check_8714938a5e45_6 : Rule := ⟨.allocated, "其他有关行政管理部门", "做好社会保障性住房管理工作"⟩
theorem rule_8714938a5e45_6 (x : Record) :
    assess check_8714938a5e45_6 x = .missing ↔
      x.inScope check_8714938a5e45_6.office check_8714938a5e45_6.matter = .yes ∧
      allocation check_8714938a5e45_6 x = .yes ∧ x.performed check_8714938a5e45_6.office check_8714938a5e45_6.matter = .no :=
  missing_iff _ _
example : tests check_8714938a5e45_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第六条（节选）　市、区人民政府有关部门在各自的职责范围内依法履行与节能有关的监督管理职责。
职责分工事项
-/
def check_ea9fad361c4a_6 : Rule := ⟨.allocated, "市、区人民政府有关部门", "依法履行与节能有关的监督管理职责"⟩
theorem rule_ea9fad361c4a_6 (x : Record) :
    assess check_ea9fad361c4a_6 x = .missing ↔
      x.inScope check_ea9fad361c4a_6.office check_ea9fad361c4a_6.matter = .yes ∧
      allocation check_ea9fad361c4a_6 x = .yes ∧ x.performed check_ea9fad361c4a_6.office check_ea9fad361c4a_6.matter = .no :=
  missing_iff _ _
example : tests check_ea9fad361c4a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第五条（节选）　市文化、旅游、经济和信息化、知识产权、市场监督管理、质量技术监督、国土房产、规划、建设等有关部门按照各自职责做好相关工作。
职责分工事项
-/
def check_43d34c56fa59_5 : Rule := ⟨.allocated, "市文化、旅游、经济和信息化、知识产权、市场监督管理、质量技术监督、国土房产、规划、建设等有关部门", "做好相关工作"⟩
theorem rule_43d34c56fa59_5 (x : Record) :
    assess check_43d34c56fa59_5 x = .missing ↔
      x.inScope check_43d34c56fa59_5.office check_43d34c56fa59_5.matter = .yes ∧
      allocation check_43d34c56fa59_5 x = .yes ∧ x.performed check_43d34c56fa59_5.office check_43d34c56fa59_5.matter = .no :=
  missing_iff _ _
example : tests check_43d34c56fa59_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
