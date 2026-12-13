import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十六条（节选）　市和区人大常委会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，由市人大常委会及时向全国人大常委会书面提出合宪性审查请求。
明列经办方与办理记录
-/
def check_0c36f6d1d318_16 : Rule :=
  ⟨"市和区人大常委会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，", "市人大常委会", .listed, "及时向全国人大常委会书面提出合宪性审查请求"⟩
theorem rule_0c36f6d1d318_16 (e : Evidence) :
    recorded check_0c36f6d1d318_16 e = true ↔ e.inScope check_0c36f6d1d318_16.context = true ∧
      e.sameMatter = true ∧ required check_0c36f6d1d318_16 e :=
  recorded_iff check_0c36f6d1d318_16 e
example : tests check_0c36f6d1d318_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第三条（节选）　没有集体经济组织管理机构的村，由村民委员会行使集体资产的管理职能。
明列经办方与办理记录
-/
def check_3983896a840e_3 : Rule :=
  ⟨"没有集体经济组织管理机构的村，", "村民委员会", .listed, "行使集体资产的管理职能"⟩
theorem rule_3983896a840e_3 (e : Evidence) :
    recorded check_3983896a840e_3 e = true ↔ e.inScope check_3983896a840e_3.context = true ∧
      e.sameMatter = true ∧ required check_3983896a840e_3 e :=
  recorded_iff check_3983896a840e_3 e
example : tests check_3983896a840e_3 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十二条（节选）　听证会由听证机构负责人主持。
明列经办方与办理记录
-/
def check_e57897d929e7_12 : Rule :=
  ⟨"听证会", "听证机构", .listed, "负责人主持"⟩
theorem rule_e57897d929e7_12 (e : Evidence) :
    recorded check_e57897d929e7_12 e = true ↔ e.inScope check_e57897d929e7_12.context = true ∧
      e.sameMatter = true ∧ required check_e57897d929e7_12 e :=
  recorded_iff check_e57897d929e7_12 e
example : tests check_e57897d929e7_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十七条（节选）　在选举日的七日以前由补选领导小组公布选民名单和代表候选人名单。
明列经办方与办理记录
-/
def check_6c08b68ed8d9_57 : Rule :=
  ⟨"在选举日的七日以前", "补选领导小组", .listed, "公布选民名单和代表候选人名单"⟩
theorem rule_6c08b68ed8d9_57 (e : Evidence) :
    recorded check_6c08b68ed8d9_57 e = true ↔ e.inScope check_6c08b68ed8d9_57.context = true ∧
      e.sameMatter = true ∧ required check_6c08b68ed8d9_57 e :=
  recorded_iff check_6c08b68ed8d9_57 e
example : tests check_6c08b68ed8d9_57 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十七条（节选）　新闻机构及其工作人员违反本条例第二十三条第二款规定，歪曲事实、进行虚假报道，造成严重不良社会影响的，由新闻出版部门依照国家有关规定予以处理。
明列经办方与办理记录
-/
def check_2fec6f709158_27 : Rule :=
  ⟨"新闻机构及其工作人员违反本条例第二十三条第二款规定，歪曲事实、进行虚假报道，造成严重不良社会影响的，", "新闻出版部门", .listed, "依照国家有关规定予以处理"⟩
theorem rule_2fec6f709158_27 (e : Evidence) :
    recorded check_2fec6f709158_27 e = true ↔ e.inScope check_2fec6f709158_27.context = true ∧
      e.sameMatter = true ∧ required check_2fec6f709158_27 e :=
  recorded_iff check_2fec6f709158_27 e
example : tests check_2fec6f709158_27 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第七十七条（节选）　农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的，由农业农村部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋。
明列经办方与办理记录
-/
def check_a4b35057b5bb_77 : Rule :=
  ⟨"农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的，", "农业农村部门", .listed, "责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋"⟩
theorem rule_a4b35057b5bb_77 (e : Evidence) :
    recorded check_a4b35057b5bb_77 e = true ↔ e.inScope check_a4b35057b5bb_77.context = true ∧
      e.sameMatter = true ∧ required check_a4b35057b5bb_77 e :=
  recorded_iff check_a4b35057b5bb_77 e
example : tests check_a4b35057b5bb_77 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十九条（节选）　违反本条例规定，擅自将规划的幼儿园建设用地改作他用的，由规划和自然资源部门依照有关规定予以处理。
明列经办方与办理记录
-/
def check_14e681cbdce0_39 : Rule :=
  ⟨"违反本条例规定，擅自将规划的幼儿园建设用地改作他用的，", "规划和自然资源部门", .listed, "依照有关规定予以处理"⟩
theorem rule_14e681cbdce0_39 (e : Evidence) :
    recorded check_14e681cbdce0_39 e = true ↔ e.inScope check_14e681cbdce0_39.context = true ∧
      e.sameMatter = true ∧ required check_14e681cbdce0_39 e :=
  recorded_iff check_14e681cbdce0_39 e
example : tests check_14e681cbdce0_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第四十二条（节选）　违反本条例规定，未经审批许可举办民办幼儿园的，由区教育行政部门会同有关部门依照民办教育有关法律、法规的规定予以查处。
牵头方与会同方的同案记录
-/
def check_14e681cbdce0_42 : Rule :=
  ⟨"违反本条例规定，未经审批许可举办民办幼儿园的，", "区教育行政部门", .joined "有关部门", "依照民办教育有关法律、法规的规定予以查处"⟩
theorem rule_14e681cbdce0_42 (e : Evidence) :
    recorded check_14e681cbdce0_42 e = true ↔ e.inScope check_14e681cbdce0_42.context = true ∧
      e.sameMatter = true ∧ required check_14e681cbdce0_42 e :=
  recorded_iff check_14e681cbdce0_42 e
example : tests check_14e681cbdce0_42 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十九条（节选）　殡仪服务收费和经营丧葬用品应当明码标价，由民政部门会同物价行政管理部门予以监督。
牵头方与会同方的同案记录
-/
def check_64835e543afa_29 : Rule :=
  ⟨"殡仪服务收费和经营丧葬用品应当明码标价，", "民政部门", .joined "物价行政管理部门", "予以监督"⟩
theorem rule_64835e543afa_29 (e : Evidence) :
    recorded check_64835e543afa_29 e = true ↔ e.inScope check_64835e543afa_29.context = true ∧
      e.sameMatter = true ∧ required check_64835e543afa_29 e :=
  recorded_iff check_64835e543afa_29 e
example : tests check_64835e543afa_29 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第四十一条（节选）　违反本条例规定，殡仪服务收费和经营丧葬用品收费不明码标价的，由物价行政管理部门按照有关法律、法规处理。
明列经办方与办理记录
-/
def check_64835e543afa_41 : Rule :=
  ⟨"违反本条例规定，殡仪服务收费和经营丧葬用品收费不明码标价的，", "物价行政管理部门", .listed, "按照有关法律、法规处理"⟩
theorem rule_64835e543afa_41 (e : Evidence) :
    recorded check_64835e543afa_41 e = true ↔ e.inScope check_64835e543afa_41.context = true ∧
      e.sameMatter = true ∧ required check_64835e543afa_41 e :=
  recorded_iff check_64835e543afa_41 e
example : tests check_64835e543afa_41 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十九条（节选）　被授予爱国卫生集体荣誉称号或者单项荣誉称号的单位或者个人，在爱国卫生检查评审中弄虚作假或者经复查不符合爱国卫生标准的，由授予单位撤销其荣誉称号。
明列经办方与办理记录
-/
def check_cdf1fbc5e57d_39 : Rule :=
  ⟨"被授予爱国卫生集体荣誉称号或者单项荣誉称号的单位或者个人，在爱国卫生检查评审中弄虚作假或者经复查不符合爱国卫生标准的，", "授予单位", .listed, "撤销其荣誉称号"⟩
theorem rule_cdf1fbc5e57d_39 (e : Evidence) :
    recorded check_cdf1fbc5e57d_39 e = true ↔ e.inScope check_cdf1fbc5e57d_39.context = true ∧
      e.sameMatter = true ∧ required check_cdf1fbc5e57d_39 e :=
  recorded_iff check_cdf1fbc5e57d_39 e
example : tests check_cdf1fbc5e57d_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十五条（节选）　市工商、税务、规划、土地等行政管理部门在园区设立分支机构，并由园区管委会检查、监督和协调其工作。
明列经办方与办理记录
-/
def check_680d457bf860_15 : Rule :=
  ⟨"市工商、税务、规划、土地等行政管理部门在园区设立分支机构，并", "园区管委会", .listed, "检查、监督和协调其工作"⟩
theorem rule_680d457bf860_15 (e : Evidence) :
    recorded check_680d457bf860_15 e = true ↔ e.inScope check_680d457bf860_15.context = true ∧
      e.sameMatter = true ∧ required check_680d457bf860_15 e :=
  recorded_iff check_680d457bf860_15 e
example : tests check_680d457bf860_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
