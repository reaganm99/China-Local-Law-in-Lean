import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四十六条（节选）　制定机关违反本条例第九条、第十条、第十一条、第四十二条、第四十三条规定，对发现存在瞒报、迟报、漏报或者报送不规范等问题的，县级以上人民代表大会常务委员会法制工作机构应当通知其限期报送或者补充报送；逾期仍不报送的，给予通报，并责令其限期改正。
后续条件和初始情形分开核对
-/
def check_b392c501fc4c_46 : Rule :=
  ⟨"制定机关违反本条例第九条、第十条、第十一条、第四十二条、第四十三条规定，对发现存在瞒报、迟报、漏报或者报送不规范等问题的", "县级以上人民代表大会常务委员会法制工作机构应当通知其限期报送或者补充报送", "逾期仍不报送的", "给予通报，并责令其限期改正", .later⟩
theorem rule_b392c501fc4c_46 (e : Evidence) :
    ((review check_b392c501fc4c_46 e).1 = .refer check_b392c501fc4c_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b392c501fc4c_46.first = .yes) ∧
    ((review check_b392c501fc4c_46 e).2 = .refer check_b392c501fc4c_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b392c501fc4c_46.second = .yes ∧ additional check_b392c501fc4c_46 e = .yes) :=
  review_iff check_b392c501fc4c_46 e
set_option maxRecDepth 4096 in
example : tests check_b392c501fc4c_46 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百条（节选）　同一机关制定的地方性法规、自治条例和单行条例，特别规定与一般规定不一致的，适用特别规定；新的规定与旧的规定不一致的，适用新的规定。
两处明示条件及对应事项核对
-/
def check_a9ef6a47ad76_100 : Rule :=
  ⟨"同一机关制定的地方性法规、自治条例和单行条例，特别规定与一般规定不一致的", "适用特别规定", "新的规定与旧的规定不一致的", "适用新的规定", .independent⟩
theorem rule_a9ef6a47ad76_100 (e : Evidence) :
    ((review check_a9ef6a47ad76_100 e).1 = .refer check_a9ef6a47ad76_100.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a9ef6a47ad76_100.first = .yes) ∧
    ((review check_a9ef6a47ad76_100 e).2 = .refer check_a9ef6a47ad76_100.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a9ef6a47ad76_100.second = .yes ∧ additional check_a9ef6a47ad76_100 e = .yes) :=
  review_iff check_a9ef6a47ad76_100 e
set_option maxRecDepth 4096 in
example : tests check_a9ef6a47ad76_100 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二十二条（节选）　民族自治地方的少数民族考生报考民族院校和广东技术师范学院的，实行单独划线、投档，择优录取；报考省内其他高等学校的，给予适当照顾。
两处明示条件及对应事项核对
-/
def check_20b9e05bf9b0_22 : Rule :=
  ⟨"民族自治地方的少数民族考生报考民族院校和广东技术师范学院的", "实行单独划线、投档，择优录取", "报考省内其他高等学校的", "给予适当照顾", .independent⟩
theorem rule_20b9e05bf9b0_22 (e : Evidence) :
    ((review check_20b9e05bf9b0_22 e).1 = .refer check_20b9e05bf9b0_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_20b9e05bf9b0_22.first = .yes) ∧
    ((review check_20b9e05bf9b0_22 e).2 = .refer check_20b9e05bf9b0_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_20b9e05bf9b0_22.second = .yes ∧ additional check_20b9e05bf9b0_22 e = .yes) :=
  review_iff check_20b9e05bf9b0_22 e
set_option maxRecDepth 4096 in
example : tests check_20b9e05bf9b0_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十三条（节选）　本人平均月缴费工资高于全省上年度职工月平均工资百分之三百的，按照全省上年度职工月平均工资的百分之三百计算；低于全省上年度职工月平均工资百分之六十的，按照全省上年度职工月平均工资的百分之六十计算。
两处明示条件及对应事项核对
-/
def check_bc79c915c2e6_33 : Rule :=
  ⟨"本人平均月缴费工资高于全省上年度职工月平均工资百分之三百的", "按照全省上年度职工月平均工资的百分之三百计算", "低于全省上年度职工月平均工资百分之六十的", "按照全省上年度职工月平均工资的百分之六十计算", .independent⟩
theorem rule_bc79c915c2e6_33 (e : Evidence) :
    ((review check_bc79c915c2e6_33 e).1 = .refer check_bc79c915c2e6_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bc79c915c2e6_33.first = .yes) ∧
    ((review check_bc79c915c2e6_33 e).2 = .refer check_bc79c915c2e6_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bc79c915c2e6_33.second = .yes ∧ additional check_bc79c915c2e6_33 e = .yes) :=
  review_iff check_bc79c915c2e6_33 e
set_option maxRecDepth 4096 in
example : tests check_bc79c915c2e6_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第六十四条（节选）　本人工资高于全省上年度职工月平均工资百分之三百的，按照全省上年度职工月平均工资的百分之三百计算；本人工资低于全省上年度职工月平均工资百分之六十的，按照全省上年度职工月平均工资的百分之六十计算。
两处明示条件及对应事项核对
-/
def check_bc79c915c2e6_64 : Rule :=
  ⟨"本人工资高于全省上年度职工月平均工资百分之三百的", "按照全省上年度职工月平均工资的百分之三百计算", "本人工资低于全省上年度职工月平均工资百分之六十的", "按照全省上年度职工月平均工资的百分之六十计算", .independent⟩
theorem rule_bc79c915c2e6_64 (e : Evidence) :
    ((review check_bc79c915c2e6_64 e).1 = .refer check_bc79c915c2e6_64.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bc79c915c2e6_64.first = .yes) ∧
    ((review check_bc79c915c2e6_64 e).2 = .refer check_bc79c915c2e6_64.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bc79c915c2e6_64.second = .yes ∧ additional check_bc79c915c2e6_64 e = .yes) :=
  review_iff check_bc79c915c2e6_64 e
set_option maxRecDepth 4096 in
example : tests check_bc79c915c2e6_64 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十九条（节选）　建设工程在保修范围和保修期限发生质量问题的，由原施工单位负责保修；属勘察、设计等其他方责任的，由责任方承担保修费用。
两处明示条件及对应事项核对
-/
def check_fd2496bc8ea2_29 : Rule :=
  ⟨"建设工程在保修范围和保修期限发生质量问题的", "由原施工单位负责保修", "属勘察、设计等其他方责任的", "由责任方承担保修费用", .independent⟩
theorem rule_fd2496bc8ea2_29 (e : Evidence) :
    ((review check_fd2496bc8ea2_29 e).1 = .refer check_fd2496bc8ea2_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd2496bc8ea2_29.first = .yes) ∧
    ((review check_fd2496bc8ea2_29 e).2 = .refer check_fd2496bc8ea2_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd2496bc8ea2_29.second = .yes ∧ additional check_fd2496bc8ea2_29 e = .yes) :=
  review_iff check_fd2496bc8ea2_29 e
set_option maxRecDepth 4096 in
example : tests check_fd2496bc8ea2_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第十四条（节选）　乡、民族乡、镇人民政府和县级以上人民政府及其相关部门的工作人员在组织、指导村务公开工作中不履行法定职责，弄虚作假、玩忽职守、滥用职权的，由有关部门给予通报批评；情节严重的，依法予以处分。
程度条件与前段情形分开核对
-/
def check_1cfec205f617_14 : Rule :=
  ⟨"乡、民族乡、镇人民政府和县级以上人民政府及其相关部门的工作人员在组织、指导村务公开工作中不履行法定职责，弄虚作假、玩忽职守、滥用职权的", "由有关部门给予通报批评", "情节严重的", "依法予以处分", .degree⟩
theorem rule_1cfec205f617_14 (e : Evidence) :
    ((review check_1cfec205f617_14 e).1 = .refer check_1cfec205f617_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1cfec205f617_14.first = .yes) ∧
    ((review check_1cfec205f617_14 e).2 = .refer check_1cfec205f617_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1cfec205f617_14.second = .yes ∧ additional check_1cfec205f617_14 e = .yes) :=
  review_iff check_1cfec205f617_14 e
set_option maxRecDepth 4096 in
example : tests check_1cfec205f617_14 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第四十四条（节选）　违反本条例关于非物质文化遗产代表性项目、保护单位或者代表性传承人的评审规定，弄虚作假的，由文化主管部门给予警告；已认定为非物质文化遗产代表性项目、保护单位或者代表性传承人的，予以撤销，并责令返还项目保护传承经费、传承人补助费。
两处明示条件及对应事项核对
-/
def check_f545c813c3d9_44 : Rule :=
  ⟨"违反本条例关于非物质文化遗产代表性项目、保护单位或者代表性传承人的评审规定，弄虚作假的", "由文化主管部门给予警告", "已认定为非物质文化遗产代表性项目、保护单位或者代表性传承人的", "予以撤销，并责令返还项目保护传承经费、传承人补助费", .independent⟩
theorem rule_f545c813c3d9_44 (e : Evidence) :
    ((review check_f545c813c3d9_44 e).1 = .refer check_f545c813c3d9_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f545c813c3d9_44.first = .yes) ∧
    ((review check_f545c813c3d9_44 e).2 = .refer check_f545c813c3d9_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f545c813c3d9_44.second = .yes ∧ additional check_f545c813c3d9_44 e = .yes) :=
  review_iff check_f545c813c3d9_44 e
set_option maxRecDepth 4096 in
example : tests check_f545c813c3d9_44 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
