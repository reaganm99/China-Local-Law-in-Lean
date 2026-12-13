import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第二十七条（节选）　实施“千万工程”工作，应当集聚资源要素，运用乡村人居环境提升成果，对农村集体财产进行系统化运营，发展农业新质生产力，培育乡村新产业、新业态，推动农村一二三产业深度融合，促进农村集体经济发展壮大和农民持续增收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8a1775960fc_27 : Rule :=
  ⟨"实施“千万工程”工作，", "本分句依上下文确定的适用主体", "", "集聚资源要素，运用乡村人居环境提升成果，对农村集体财产进行系统化运营，发展农业新质生产力，培育乡村新产业、新业态，推动农村一二三产业深度融合，促进农村集体经济发展壮大和农民持续增收", .duty⟩
theorem rule_d8a1775960fc_27 (e : Evidence) :
    review check_d8a1775960fc_27 e = outcome check_d8a1775960fc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_27.context = .yes ∧ e.party check_d8a1775960fc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_27.action = .yes ∧ qualification check_d8a1775960fc_27 e = .yes :=
  review_iff check_d8a1775960fc_27 e
example : tests check_d8a1775960fc_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三十四条（节选）　县级以上人民政府制定的新型农业经营主体扶持政策应当与带动农户增收挂钩。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8a1775960fc_34 : Rule :=
  ⟨"县级以上人民政府制定的新型农业经营主体扶持政策", "本分句依上下文确定的适用主体", "", "与带动农户增收挂钩", .duty⟩
theorem rule_d8a1775960fc_34 (e : Evidence) :
    review check_d8a1775960fc_34 e = outcome check_d8a1775960fc_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_34.context = .yes ∧ e.party check_d8a1775960fc_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_34.action = .yes ∧ qualification check_d8a1775960fc_34 e = .yes :=
  review_iff check_d8a1775960fc_34 e
example : tests check_d8a1775960fc_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第二十九条（节选）　专利行政部门查处假冒专利、重复侵权、有重大影响的专利侵权案件，公安、工商、质量技术监督等部门应当协同配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22d3c53fcb99_29 : Rule :=
  ⟨"专利行政部门查处假冒专利、重复侵权、有重大影响的专利侵权案件", "公安、工商、质量技术监督等部门", "", "协同配合", .duty⟩
theorem rule_22d3c53fcb99_29 (e : Evidence) :
    review check_22d3c53fcb99_29 e = outcome check_22d3c53fcb99_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_22d3c53fcb99_29.context = .yes ∧ e.party check_22d3c53fcb99_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22d3c53fcb99_29.action = .yes ∧ qualification check_22d3c53fcb99_29 e = .yes :=
  review_iff check_22d3c53fcb99_29 e
example : tests check_22d3c53fcb99_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第三十条（节选）　省、设区的市人民政府应当建立和完善中医药科技创新体系、评价体系和管理体制,将中医药科学研究纳入科技发展规划，安排中医药科技创新项目资金，组织实施中医药重大科技计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_baf7d672ccde_30 : Rule :=
  ⟨"省、设区的市人民政府", "省、设区的市人民政府", "", "建立和完善中医药科技创新体系、评价体系和管理体制,将中医药科学研究纳入科技发展规划，安排中医药科技创新项目资金，组织实施中医药重大科技计划", .duty⟩
theorem rule_baf7d672ccde_30 (e : Evidence) :
    review check_baf7d672ccde_30 e = outcome check_baf7d672ccde_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_baf7d672ccde_30.context = .yes ∧ e.party check_baf7d672ccde_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baf7d672ccde_30.action = .yes ∧ qualification check_baf7d672ccde_30 e = .yes :=
  review_iff check_baf7d672ccde_30 e
example : tests check_baf7d672ccde_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第九条（节选）　各代表团可以分设若干代表小组，代表小组会议推选小组召集人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c378060d1ceb_9 : Rule :=
  ⟨"各代表团", "各代表团", "", "分设若干代表小组，代表小组会议推选小组召集人", .choice⟩
theorem rule_c378060d1ceb_9 (e : Evidence) :
    review check_c378060d1ceb_9 e = outcome check_c378060d1ceb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c378060d1ceb_9.context = .yes ∧ e.party check_c378060d1ceb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c378060d1ceb_9.action = .yes ∧ qualification check_c378060d1ceb_9 e = .yes :=
  review_iff check_c378060d1ceb_9 e
example : tests check_c378060d1ceb_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第二十四条（节选）　职工董事、职工监事的候选人中应当有工会负责人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bce3ffa604a_24 : Rule :=
  ⟨"职工董事、职工监事的候选人中", "本分句依上下文确定的适用主体", "", "有工会负责人", .duty⟩
theorem rule_4bce3ffa604a_24 (e : Evidence) :
    review check_4bce3ffa604a_24 e = outcome check_4bce3ffa604a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bce3ffa604a_24.context = .yes ∧ e.party check_4bce3ffa604a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bce3ffa604a_24.action = .yes ∧ qualification check_4bce3ffa604a_24 e = .yes :=
  review_iff check_4bce3ffa604a_24 e
example : tests check_4bce3ffa604a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当建立以企业为主体、市场为导向、产学研紧密结合的技术创新制度，发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ba7229fe39b_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立以企业为主体、市场为导向、产学研紧密结合的技术创新制度，发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用", .duty⟩
theorem rule_5ba7229fe39b_8 (e : Evidence) :
    review check_5ba7229fe39b_8 e = outcome check_5ba7229fe39b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ba7229fe39b_8.context = .yes ∧ e.party check_5ba7229fe39b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ba7229fe39b_8.action = .yes ∧ qualification check_5ba7229fe39b_8 e = .yes :=
  review_iff check_5ba7229fe39b_8 e
example : tests check_5ba7229fe39b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十八条（节选）　行政机关需要委托中介机构提供相关报告作为行政许可依据的，中介机构应当向社会公开承诺出具相关报告的期限，并将相关承诺期限报有关中介机构行业主管部门备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75335300d542_28 : Rule :=
  ⟨"行政机关需要委托中介机构提供相关报告作为行政许可依据的", "中介机构", "", "向社会公开承诺出具相关报告的期限，并将相关承诺期限报有关中介机构行业主管部门备案", .duty⟩
theorem rule_75335300d542_28 (e : Evidence) :
    review check_75335300d542_28 e = outcome check_75335300d542_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_75335300d542_28.context = .yes ∧ e.party check_75335300d542_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75335300d542_28.action = .yes ∧ qualification check_75335300d542_28 e = .yes :=
  review_iff check_75335300d542_28 e
example : tests check_75335300d542_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十一条（节选）　各级国家机关在日常监管、行政许可、资质等级评定、政府采购、政府投资项目招标投标、资金扶持、公共资源交易、进出口管理、定期检验、国家工作人员招录、表彰奖励等工作中，应当依法查询信息主体的信用档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9254a041d75b_21 : Rule :=
  ⟨"各级国家机关在日常监管、行政许可、资质等级评定、政府采购、政府投资项目招标投标、资金扶持、公共资源交易、进出口管理、定期检验、国家工作人员招录、表彰奖励等工作中，", "本分句依上下文确定的适用主体", "依法", "查询信息主体的信用档案", .duty⟩
theorem rule_9254a041d75b_21 (e : Evidence) :
    review check_9254a041d75b_21 e = outcome check_9254a041d75b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9254a041d75b_21.context = .yes ∧ e.party check_9254a041d75b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9254a041d75b_21.action = .yes ∧ qualification check_9254a041d75b_21 e = .yes :=
  review_iff check_9254a041d75b_21 e
example : tests check_9254a041d75b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第三十条（节选）　省公共数据主管部门应当会同省网信、公安、经济和信息化等部门制定公共数据脱敏、脱密等技术规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45e0a4ea979f_30 : Rule :=
  ⟨"省公共数据主管部门", "省公共数据主管部门", "", "会同省网信、公安、经济和信息化等部门制定公共数据脱敏、脱密等技术规范", .duty⟩
theorem rule_45e0a4ea979f_30 (e : Evidence) :
    review check_45e0a4ea979f_30 e = outcome check_45e0a4ea979f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_45e0a4ea979f_30.context = .yes ∧ e.party check_45e0a4ea979f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45e0a4ea979f_30.action = .yes ∧ qualification check_45e0a4ea979f_30 e = .yes :=
  review_iff check_45e0a4ea979f_30 e
example : tests check_45e0a4ea979f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第八条（节选）　辅警的用人额度应当按照当地经济社会发展、实有人口、社会治安状况、辖区面积以及已有人民警察配备等情况综合确定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27ae4f0e088d_8 : Rule :=
  ⟨"辅警的用人额度", "本分句依上下文确定的适用主体", "", "按照当地经济社会发展、实有人口、社会治安状况、辖区面积以及已有人民警察配备等情况综合确定", .duty⟩
theorem rule_27ae4f0e088d_8 (e : Evidence) :
    review check_27ae4f0e088d_8 e = outcome check_27ae4f0e088d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_27ae4f0e088d_8.context = .yes ∧ e.party check_27ae4f0e088d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27ae4f0e088d_8.action = .yes ∧ qualification check_27ae4f0e088d_8 e = .yes :=
  review_iff check_27ae4f0e088d_8 e
example : tests check_27ae4f0e088d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第三十五条（节选）　公安机关应当对辅警的政治素质、业务能力、工作绩效、培训训练等情况进行考核；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27ae4f0e088d_35 : Rule :=
  ⟨"公安机关", "公安机关", "", "对辅警的政治素质、业务能力、工作绩效、培训训练等情况进行考核", .duty⟩
theorem rule_27ae4f0e088d_35 (e : Evidence) :
    review check_27ae4f0e088d_35 e = outcome check_27ae4f0e088d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_27ae4f0e088d_35.context = .yes ∧ e.party check_27ae4f0e088d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27ae4f0e088d_35.action = .yes ∧ qualification check_27ae4f0e088d_35 e = .yes :=
  review_iff check_27ae4f0e088d_35 e
example : tests check_27ae4f0e088d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第三十七条（节选）　遇有危害公共安全和人身财产安全的紧急情况，在人民警察指挥或者带领下，辅警可以协助使用约束性警械。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27ae4f0e088d_37 : Rule :=
  ⟨"遇有危害公共安全和人身财产安全的紧急情况，在人民警察指挥或者带领下，辅警", "本分句依上下文确定的适用主体", "", "协助使用约束性警械", .choice⟩
theorem rule_27ae4f0e088d_37 (e : Evidence) :
    review check_27ae4f0e088d_37 e = outcome check_27ae4f0e088d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_27ae4f0e088d_37.context = .yes ∧ e.party check_27ae4f0e088d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27ae4f0e088d_37.action = .yes ∧ qualification check_27ae4f0e088d_37 e = .yes :=
  review_iff check_27ae4f0e088d_37 e
example : tests check_27ae4f0e088d_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第三十八条（节选）　辅警应当执行公安机关及其人民警察的决定和命令。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27ae4f0e088d_38 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "执行公安机关及其人民警察的决定和命令", .duty⟩
theorem rule_27ae4f0e088d_38 (e : Evidence) :
    review check_27ae4f0e088d_38 e = outcome check_27ae4f0e088d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_27ae4f0e088d_38.context = .yes ∧ e.party check_27ae4f0e088d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27ae4f0e088d_38.action = .yes ∧ qualification check_27ae4f0e088d_38 e = .yes :=
  review_iff check_27ae4f0e088d_38 e
example : tests check_27ae4f0e088d_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第四十四条（节选）　辅警在履行职责过程中严重违纪违法，指挥或者带领辅警履行职责的人民警察存在管理失职失责的，应当予以追责问责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27ae4f0e088d_44 : Rule :=
  ⟨"辅警在履行职责过程中严重违纪违法，指挥或者带领辅警履行职责的人民警察存在管理失职失责的，", "本分句依上下文确定的适用主体", "", "予以追责问责", .duty⟩
theorem rule_27ae4f0e088d_44 (e : Evidence) :
    review check_27ae4f0e088d_44 e = outcome check_27ae4f0e088d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_27ae4f0e088d_44.context = .yes ∧ e.party check_27ae4f0e088d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27ae4f0e088d_44.action = .yes ∧ qualification check_27ae4f0e088d_44 e = .yes :=
  review_iff check_27ae4f0e088d_44 e
example : tests check_27ae4f0e088d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十六条（节选）　县级以上人民政府交通运输主管部门可以在公路上设置固定超限运输检测站点，对货运车辆的车货总质量、总长度、总宽度和总高度进行检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d18ec3078464_36 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "县级以上人民政府交通运输主管部门", "", "在公路上设置固定超限运输检测站点，对货运车辆的车货总质量、总长度、总宽度和总高度进行检测", .choice⟩
theorem rule_d18ec3078464_36 (e : Evidence) :
    review check_d18ec3078464_36 e = outcome check_d18ec3078464_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d18ec3078464_36.context = .yes ∧ e.party check_d18ec3078464_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d18ec3078464_36.action = .yes ∧ qualification check_d18ec3078464_36 e = .yes :=
  review_iff check_d18ec3078464_36 e
example : tests check_d18ec3078464_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第十条（节选）　县级以上人民政府卫生健康、医疗保障部门应当支持驻地部队做好军人军属医疗保障服务工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf0e4d708f81_10 : Rule :=
  ⟨"县级以上人民政府卫生健康、医疗保障部门", "县级以上人民政府卫生健康、医疗保障部门", "", "支持驻地部队做好军人军属医疗保障服务工作", .duty⟩
theorem rule_bf0e4d708f81_10 (e : Evidence) :
    review check_bf0e4d708f81_10 e = outcome check_bf0e4d708f81_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf0e4d708f81_10.context = .yes ∧ e.party check_bf0e4d708f81_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf0e4d708f81_10.action = .yes ∧ qualification check_bf0e4d708f81_10 e = .yes :=
  review_iff check_bf0e4d708f81_10 e
example : tests check_bf0e4d708f81_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第十四条（节选）　分居两地的军人配偶，其所在单位在工作安排方面应当予以照顾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf0e4d708f81_14 : Rule :=
  ⟨"分居两地的军人配偶，其所在单位在工作安排方面", "本分句依上下文确定的适用主体", "", "予以照顾", .duty⟩
theorem rule_bf0e4d708f81_14 (e : Evidence) :
    review check_bf0e4d708f81_14 e = outcome check_bf0e4d708f81_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf0e4d708f81_14.context = .yes ∧ e.party check_bf0e4d708f81_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf0e4d708f81_14.action = .yes ∧ qualification check_bf0e4d708f81_14 e = .yes :=
  review_iff check_bf0e4d708f81_14 e
example : tests check_bf0e4d708f81_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二十五条（节选）　人民法院、人民检察院、公安机关应当依法惩治侵害军人军属权益的违法犯罪行为，及时处理涉及军人军属的纠纷案件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf0e4d708f81_25 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "依法", "惩治侵害军人军属权益的违法犯罪行为，及时处理涉及军人军属的纠纷案件", .duty⟩
theorem rule_bf0e4d708f81_25 (e : Evidence) :
    review check_bf0e4d708f81_25 e = outcome check_bf0e4d708f81_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf0e4d708f81_25.context = .yes ∧ e.party check_bf0e4d708f81_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf0e4d708f81_25.action = .yes ∧ qualification check_bf0e4d708f81_25 e = .yes :=
  review_iff check_bf0e4d708f81_25 e
example : tests check_bf0e4d708f81_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第二十条（节选）　利用植保无人驾驶航空器施药的，应当遵守无人驾驶航空器飞行管理相关法律、法规，充分考虑气象条件、相邻农作物等因素，合理控制无人驾驶航空器的飞行高度、路线和与周边地块的距离，及时通过在作业区域显著位置张贴告示等方式公告作业范围、时间、施药种类以及注意事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25fcea670052_20 : Rule :=
  ⟨"利用植保无人驾驶航空器施药的，", "本分句依上下文确定的适用主体", "", "遵守无人驾驶航空器飞行管理相关法律、法规，充分考虑气象条件、相邻农作物等因素，合理控制无人驾驶航空器的飞行高度、路线和与周边地块的距离，及时通过在作业区域显著位置张贴告示等方式公告作业范围、时间、施药种类以及注意事项", .duty⟩
theorem rule_25fcea670052_20 (e : Evidence) :
    review check_25fcea670052_20 e = outcome check_25fcea670052_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_25fcea670052_20.context = .yes ∧ e.party check_25fcea670052_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25fcea670052_20.action = .yes ∧ qualification check_25fcea670052_20 e = .yes :=
  review_iff check_25fcea670052_20 e
example : tests check_25fcea670052_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十二条（节选）　劳动人事争议仲裁委员会设主任一名，副主任和委员若干名，总人数应当是单数；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab03911eb670_12 : Rule :=
  ⟨"劳动人事争议仲裁委员会设主任一名，副主任和委员若干名，总人数", "本分句依上下文确定的适用主体", "", "是单数", .duty⟩
theorem rule_ab03911eb670_12 (e : Evidence) :
    review check_ab03911eb670_12 e = outcome check_ab03911eb670_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab03911eb670_12.context = .yes ∧ e.party check_ab03911eb670_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab03911eb670_12.action = .yes ∧ qualification check_ab03911eb670_12 e = .yes :=
  review_iff check_ab03911eb670_12 e
example : tests check_ab03911eb670_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第三条（节选）　医疗保障应当坚持覆盖全民、城乡统筹、权责清晰、保障适度、可持续方针，遵循保障水平与经济社会发展水平相适应、权利与义务相对应、公平与效率相结合原则，统筹推进医保、医疗、医药联动改革。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52971fd3a364_3 : Rule :=
  ⟨"医疗保障", "本分句依上下文确定的适用主体", "", "坚持覆盖全民、城乡统筹、权责清晰、保障适度、可持续方针，遵循保障水平与经济社会发展水平相适应、权利与义务相对应、公平与效率相结合原则，统筹推进医保、医疗、医药联动改革", .duty⟩
theorem rule_52971fd3a364_3 (e : Evidence) :
    review check_52971fd3a364_3 e = outcome check_52971fd3a364_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_52971fd3a364_3.context = .yes ∧ e.party check_52971fd3a364_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52971fd3a364_3.action = .yes ∧ qualification check_52971fd3a364_3 e = .yes :=
  review_iff check_52971fd3a364_3 e
example : tests check_52971fd3a364_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十三条（节选）　城乡居民基本医疗保险参保人员，应当在每年年底前向税务机关缴纳下一年度的城乡居民基本医疗保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52971fd3a364_23 : Rule :=
  ⟨"城乡居民基本医疗保险参保人员，", "本分句依上下文确定的适用主体", "", "在每年年底前向税务机关缴纳下一年度的城乡居民基本医疗保险费", .duty⟩
theorem rule_52971fd3a364_23 (e : Evidence) :
    review check_52971fd3a364_23 e = outcome check_52971fd3a364_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_52971fd3a364_23.context = .yes ∧ e.party check_52971fd3a364_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52971fd3a364_23.action = .yes ∧ qualification check_52971fd3a364_23 e = .yes :=
  review_iff check_52971fd3a364_23 e
example : tests check_52971fd3a364_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第四十条（节选）　定点医疗机构应当按照规定对参保人员医疗检验、检查实行信息共享和检验结果互认，避免过度检验、检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52971fd3a364_40 : Rule :=
  ⟨"定点医疗机构", "定点医疗机构", "", "按照规定对参保人员医疗检验、检查实行信息共享和检验结果互认，避免过度检验、检查", .duty⟩
theorem rule_52971fd3a364_40 (e : Evidence) :
    review check_52971fd3a364_40 e = outcome check_52971fd3a364_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_52971fd3a364_40.context = .yes ∧ e.party check_52971fd3a364_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52971fd3a364_40.action = .yes ∧ qualification check_52971fd3a364_40 e = .yes :=
  review_iff check_52971fd3a364_40 e
example : tests check_52971fd3a364_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第三十四条（节选）　外籍华人在本省的有关权益保护，除法律、法规有特别规定的以外，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eeb3a9097f59_34 : Rule :=
  ⟨"外籍华人在本省的有关权益保护，除法律、法规有特别规定的以外，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_eeb3a9097f59_34 (e : Evidence) :
    review check_eeb3a9097f59_34 e = outcome check_eeb3a9097f59_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_eeb3a9097f59_34.context = .yes ∧ e.party check_eeb3a9097f59_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eeb3a9097f59_34.action = .yes ∧ qualification check_eeb3a9097f59_34 e = .yes :=
  review_iff check_eeb3a9097f59_34 e
example : tests check_eeb3a9097f59_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十九条（节选）　如果只选一人，候选人应当为两人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ec180083ac7_49 : Rule :=
  ⟨"如果只选一人，候选人", "本分句依上下文确定的适用主体", "", "为两人", .duty⟩
theorem rule_9ec180083ac7_49 (e : Evidence) :
    review check_9ec180083ac7_49 e = outcome check_9ec180083ac7_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ec180083ac7_49.context = .yes ∧ e.party check_9ec180083ac7_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ec180083ac7_49.action = .yes ∧ qualification check_9ec180083ac7_49 e = .yes :=
  review_iff check_9ec180083ac7_49 e
example : tests check_9ec180083ac7_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第十四条（节选）　经营者不得实施反不正当竞争法规定的侵犯商业秘密的行为。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72fef06329bb_14 : Rule :=
  ⟨"经营者", "经营者", "", "实施反不正当竞争法规定的侵犯商业秘密的行为", .ban⟩
theorem rule_72fef06329bb_14 (e : Evidence) :
    review check_72fef06329bb_14 e = outcome check_72fef06329bb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_72fef06329bb_14.context = .yes ∧ e.party check_72fef06329bb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72fef06329bb_14.action = .yes ∧ qualification check_72fef06329bb_14 e = .yes :=
  review_iff check_72fef06329bb_14 e
example : tests check_72fef06329bb_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第十一条（节选）　反走私综合治理协调机构根据需要，可以组织公安、市场监督管理、烟草专卖、林业、生态环境、农业农村、交通运输、商务、渔业、海事等部门在走私高发的港口、内河、公路等区域或者货物集散地，对涉嫌走私违法犯罪行为或者无合法来源证明进口货物经营行为实施联合执法或者专项整治。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c5e39e511937_11 : Rule :=
  ⟨"反走私综合治理协调机构根据需要，", "本分句依上下文确定的适用主体", "", "组织公安、市场监督管理、烟草专卖、林业、生态环境、农业农村、交通运输、商务、渔业、海事等部门在走私高发的港口、内河、公路等区域或者货物集散地，对涉嫌走私违法犯罪行为或者无合法来源证明进口货物经营行为实施联合执法或者专项整治", .choice⟩
theorem rule_c5e39e511937_11 (e : Evidence) :
    review check_c5e39e511937_11 e = outcome check_c5e39e511937_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5e39e511937_11.context = .yes ∧ e.party check_c5e39e511937_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5e39e511937_11.action = .yes ∧ qualification check_c5e39e511937_11 e = .yes :=
  review_iff check_c5e39e511937_11 e
example : tests check_c5e39e511937_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第二十九条（节选）　利用生物质资源生产的燃气、热力，符合城镇燃气、热力管网的入网技术标准的，经营燃气、热力管网的企业应当接收其入网，按照国家和省核定的价格全额收购并及时、足额结算款项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1a3141355f3_29 : Rule :=
  ⟨"利用生物质资源生产的燃气、热力，符合城镇燃气、热力管网的入网技术标准的", "经营燃气、热力管网的企业", "", "接收其入网，按照国家和省核定的价格全额收购并及时、足额结算款项", .duty⟩
theorem rule_b1a3141355f3_29 (e : Evidence) :
    review check_b1a3141355f3_29 e = outcome check_b1a3141355f3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1a3141355f3_29.context = .yes ∧ e.party check_b1a3141355f3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1a3141355f3_29.action = .yes ∧ qualification check_b1a3141355f3_29 e = .yes :=
  review_iff check_b1a3141355f3_29 e
example : tests check_b1a3141355f3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十条（节选）　利用能源作物、餐厨废弃物等生产的生物液体燃料，符合国家标准的，石油销售企业应当将其纳入燃料销售体系，按照国家和省核定的价格全额收购并及时、足额结算款项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1a3141355f3_30 : Rule :=
  ⟨"利用能源作物、餐厨废弃物等生产的生物液体燃料，符合国家标准的", "石油销售企业", "", "将其纳入燃料销售体系，按照国家和省核定的价格全额收购并及时、足额结算款项", .duty⟩
theorem rule_b1a3141355f3_30 (e : Evidence) :
    review check_b1a3141355f3_30 e = outcome check_b1a3141355f3_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1a3141355f3_30.context = .yes ∧ e.party check_b1a3141355f3_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1a3141355f3_30.action = .yes ∧ qualification check_b1a3141355f3_30 e = .yes :=
  review_iff check_b1a3141355f3_30 e
example : tests check_b1a3141355f3_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十一条（节选）　台湾同胞投资者和随行家属，以及在本省合法就业的台湾同胞和随行家属，已经在台湾地区或者其他国家和地区取得有效机动车驾驶证的，可以按照有关规定在所在地公安机关申请换领机动车驾驶证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68e78f9bb642_21 : Rule :=
  ⟨"台湾同胞投资者和随行家属，以及在本省合法就业的台湾同胞和随行家属，已经在台湾地区或者其他国家和地区取得有效机动车驾驶证的，", "本分句依上下文确定的适用主体", "", "按照有关规定在所在地公安机关申请换领机动车驾驶证", .choice⟩
theorem rule_68e78f9bb642_21 (e : Evidence) :
    review check_68e78f9bb642_21 e = outcome check_68e78f9bb642_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_68e78f9bb642_21.context = .yes ∧ e.party check_68e78f9bb642_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68e78f9bb642_21.action = .yes ∧ qualification check_68e78f9bb642_21 e = .yes :=
  review_iff check_68e78f9bb642_21 e
example : tests check_68e78f9bb642_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四条（节选）　常务委员会行使监督职权，应当注重精准选题，深入调查研究，丰富监督方式，规范监督程序，建立监督联动协同贯通机制和审议意见交办清单制度，推进监督工作智能化，提升人民群众参与度获得感，提升省域治理法治化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7dd7269b174e_4 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "注重精准选题，深入调查研究，丰富监督方式，规范监督程序，建立监督联动协同贯通机制和审议意见交办清单制度，推进监督工作智能化，提升人民群众参与度获得感，提升省域治理法治化水平", .duty⟩
theorem rule_7dd7269b174e_4 (e : Evidence) :
    review check_7dd7269b174e_4 e = outcome check_7dd7269b174e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dd7269b174e_4.context = .yes ∧ e.party check_7dd7269b174e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dd7269b174e_4.action = .yes ∧ qualification check_7dd7269b174e_4 e = .yes :=
  review_iff check_7dd7269b174e_4 e
example : tests check_7dd7269b174e_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第十二条（节选）　省、设区的市哲学社会科学工作机构应当围绕哲学社会科学领域重大学术理论、经济社会发展重大问题，设立哲学社会科学研究课题并予以资助，鼓励和支持开展跨部门跨区域跨学科合作研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_847150fa57fb_12 : Rule :=
  ⟨"省、设区的市哲学社会科学工作机构", "省、设区的市哲学社会科学工作机构", "", "围绕哲学社会科学领域重大学术理论、经济社会发展重大问题，设立哲学社会科学研究课题并予以资助，鼓励和支持开展跨部门跨区域跨学科合作研究", .duty⟩
theorem rule_847150fa57fb_12 (e : Evidence) :
    review check_847150fa57fb_12 e = outcome check_847150fa57fb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_847150fa57fb_12.context = .yes ∧ e.party check_847150fa57fb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847150fa57fb_12.action = .yes ∧ qualification check_847150fa57fb_12 e = .yes :=
  review_iff check_847150fa57fb_12 e
example : tests check_847150fa57fb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第四十五条（节选）　县级以上人民政府及其农业农村、生态环境等主管部门，应当建立健全动物医疗废物回收处置体系，实现动物医疗废物全过程闭环管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_309bb9be6370_45 : Rule :=
  ⟨"县级以上人民政府及其农业农村、生态环境等主管部门，", "本分句依上下文确定的适用主体", "", "建立健全动物医疗废物回收处置体系，实现动物医疗废物全过程闭环管理", .duty⟩
theorem rule_309bb9be6370_45 (e : Evidence) :
    review check_309bb9be6370_45 e = outcome check_309bb9be6370_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_309bb9be6370_45.context = .yes ∧ e.party check_309bb9be6370_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_309bb9be6370_45.action = .yes ∧ qualification check_309bb9be6370_45 e = .yes :=
  review_iff check_309bb9be6370_45 e
example : tests check_309bb9be6370_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第五十四条（节选）　经济和信息化、科学技术等主管部门应当推动可降解一次性口罩的技术研发和生产。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_309bb9be6370_54 : Rule :=
  ⟨"经济和信息化、科学技术等主管部门", "经济和信息化、科学技术等主管部门", "", "推动可降解一次性口罩的技术研发和生产", .duty⟩
theorem rule_309bb9be6370_54 (e : Evidence) :
    review check_309bb9be6370_54 e = outcome check_309bb9be6370_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_309bb9be6370_54.context = .yes ∧ e.party check_309bb9be6370_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_309bb9be6370_54.action = .yes ∧ qualification check_309bb9be6370_54 e = .yes :=
  review_iff check_309bb9be6370_54 e
example : tests check_309bb9be6370_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第十一条（节选）　国土空间设计成果的主要管控要求应当为国土空间规划编制、修改提供技术支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60cad60d0f0b_11 : Rule :=
  ⟨"国土空间设计成果的主要管控要求", "国土空间设计成果的主要管控要求", "", "为国土空间规划编制、修改提供技术支撑", .duty⟩
theorem rule_60cad60d0f0b_11 (e : Evidence) :
    review check_60cad60d0f0b_11 e = outcome check_60cad60d0f0b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_60cad60d0f0b_11.context = .yes ∧ e.party check_60cad60d0f0b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60cad60d0f0b_11.action = .yes ∧ qualification check_60cad60d0f0b_11 e = .yes :=
  review_iff check_60cad60d0f0b_11 e
example : tests check_60cad60d0f0b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十一条（节选）　城镇建设用地一般应当集中布局在城镇开发边界内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60cad60d0f0b_31 : Rule :=
  ⟨"城镇建设用地一般", "本分句依上下文确定的适用主体", "", "集中布局在城镇开发边界内", .duty⟩
theorem rule_60cad60d0f0b_31 (e : Evidence) :
    review check_60cad60d0f0b_31 e = outcome check_60cad60d0f0b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_60cad60d0f0b_31.context = .yes ∧ e.party check_60cad60d0f0b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60cad60d0f0b_31.action = .yes ∧ qualification check_60cad60d0f0b_31 e = .yes :=
  review_iff check_60cad60d0f0b_31 e
example : tests check_60cad60d0f0b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十五条（节选）　房屋征收部门交付用于产权调换房屋的，被征收人应当自交付后六个月内腾退周转用房。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_384a6841e707_25 : Rule :=
  ⟨"房屋征收部门交付用于产权调换房屋的，被征收人", "本分句依上下文确定的适用主体", "", "自交付后六个月内腾退周转用房", .duty⟩
theorem rule_384a6841e707_25 (e : Evidence) :
    review check_384a6841e707_25 e = outcome check_384a6841e707_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_384a6841e707_25.context = .yes ∧ e.party check_384a6841e707_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_384a6841e707_25.action = .yes ∧ qualification check_384a6841e707_25 e = .yes :=
  review_iff check_384a6841e707_25 e
example : tests check_384a6841e707_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二十三条（节选）　土地管理部门对土地违法案件进行调查时，被调查单位和个人应主动配合，如实回答询问，提供有关情况和资料，不得拒绝。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_148161758c79_23 : Rule :=
  ⟨"土地管理部门对土地违法案件进行调查时，被调查单位和个人应主动配合，如实回答询问，提供有关情况和资料，", "本分句依上下文确定的适用主体", "", "拒绝", .ban⟩
theorem rule_148161758c79_23 (e : Evidence) :
    review check_148161758c79_23 e = outcome check_148161758c79_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_148161758c79_23.context = .yes ∧ e.party check_148161758c79_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_148161758c79_23.action = .yes ∧ qualification check_148161758c79_23 e = .yes :=
  review_iff check_148161758c79_23 e
example : tests check_148161758c79_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十四条（节选）　经依法批准的国土空间规划，任何组织或者个人不得擅自修改。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e17812b3f9ad_14 : Rule :=
  ⟨"经依法批准的国土空间规划", "任何组织或者个人", "", "擅自修改", .ban⟩
theorem rule_e17812b3f9ad_14 (e : Evidence) :
    review check_e17812b3f9ad_14 e = outcome check_e17812b3f9ad_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e17812b3f9ad_14.context = .yes ∧ e.party check_e17812b3f9ad_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e17812b3f9ad_14.action = .yes ∧ qualification check_e17812b3f9ad_14 e = .yes :=
  review_iff check_e17812b3f9ad_14 e
example : tests check_e17812b3f9ad_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十二条（节选）　省人民代表大会及其常务委员会根据长三角地区高质量一体化发展的具体情况和实际需要，可以与上海市、江苏省、安徽省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c36d7bfedabb_82 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据长三角地区高质量一体化发展的具体情况和实际需要，", "本分句依上下文确定的适用主体", "", "与上海市、江苏省、安徽省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_c36d7bfedabb_82 (e : Evidence) :
    review check_c36d7bfedabb_82 e = outcome check_c36d7bfedabb_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_c36d7bfedabb_82.context = .yes ∧ e.party check_c36d7bfedabb_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c36d7bfedabb_82.action = .yes ∧ qualification check_c36d7bfedabb_82 e = .yes :=
  review_iff check_c36d7bfedabb_82 e
example : tests check_c36d7bfedabb_82 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十九条（节选）　民间借贷当事人持民间借贷合同、借款交付凭证和备案证明向公证机构申请办理赋予强制执行效力公证的，公证机构应当依法予以办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2aa226d2ee0f_19 : Rule :=
  ⟨"民间借贷当事人持民间借贷合同、借款交付凭证和备案证明向公证机构申请办理赋予强制执行效力公证的", "公证机构", "依法", "予以办理", .duty⟩
theorem rule_2aa226d2ee0f_19 (e : Evidence) :
    review check_2aa226d2ee0f_19 e = outcome check_2aa226d2ee0f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa226d2ee0f_19.context = .yes ∧ e.party check_2aa226d2ee0f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa226d2ee0f_19.action = .yes ∧ qualification check_2aa226d2ee0f_19 e = .yes :=
  review_iff check_2aa226d2ee0f_19 e
example : tests check_2aa226d2ee0f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第十七条（节选）　对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段，县级人民政府应当及时划定为地质灾害危险区，予以公告，并在其边界设置明显的警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae19cd47572f_17 : Rule :=
  ⟨"对出现地质灾害前兆、可能造成人员伤亡或者重大财产损失的区域和地段", "县级人民政府", "及时", "划定为地质灾害危险区，予以公告，并在其边界设置明显的警示标志", .duty⟩
theorem rule_ae19cd47572f_17 (e : Evidence) :
    review check_ae19cd47572f_17 e = outcome check_ae19cd47572f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae19cd47572f_17.context = .yes ∧ e.party check_ae19cd47572f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae19cd47572f_17.action = .yes ∧ qualification check_ae19cd47572f_17 e = .yes :=
  review_iff check_ae19cd47572f_17 e
example : tests check_ae19cd47572f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第二十三条（节选）　县级以上人民政府国土资源、建设、规划、交通运输、水利等部门，应当按照各自职责加强对基坑降排水、地下空间开挖、大面积堆载等工程施工作业的监督检查，预防和减少工程性地面沉降以及其他地质灾害的发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae19cd47572f_23 : Rule :=
  ⟨"县级以上人民政府国土资源、建设、规划、交通运输、水利等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责加强对基坑降排水、地下空间开挖、大面积堆载等工程施工作业的监督检查，预防和减少工程性地面沉降以及其他地质灾害的发生", .duty⟩
theorem rule_ae19cd47572f_23 (e : Evidence) :
    review check_ae19cd47572f_23 e = outcome check_ae19cd47572f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae19cd47572f_23.context = .yes ∧ e.party check_ae19cd47572f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae19cd47572f_23.action = .yes ∧ qualification check_ae19cd47572f_23 e = .yes :=
  review_iff check_ae19cd47572f_23 e
example : tests check_ae19cd47572f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十条（节选）　实施公共服务设施更新的，应当综合考虑养老托育、医疗健康、体育健身、社区食堂、文化休闲、便民商业、家政服务等民生需求，规划建设或者利用闲置场所改建公共服务设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a369c3f6ba6e_20 : Rule :=
  ⟨"实施公共服务设施更新的，", "本分句依上下文确定的适用主体", "", "综合考虑养老托育、医疗健康、体育健身、社区食堂、文化休闲、便民商业、家政服务等民生需求，规划建设或者利用闲置场所改建公共服务设施", .duty⟩
theorem rule_a369c3f6ba6e_20 (e : Evidence) :
    review check_a369c3f6ba6e_20 e = outcome check_a369c3f6ba6e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a369c3f6ba6e_20.context = .yes ∧ e.party check_a369c3f6ba6e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a369c3f6ba6e_20.action = .yes ∧ qualification check_a369c3f6ba6e_20 e = .yes :=
  review_iff check_a369c3f6ba6e_20 e
example : tests check_a369c3f6ba6e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四十条（节选）　施工单位在拆除房屋或者其他建筑物时，应当在施工工地设置硬质围挡，采取加压喷淋等措施，抑制扬尘产生；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54f0da2e9810_40 : Rule :=
  ⟨"施工单位在拆除房屋或者其他建筑物时，", "本分句依上下文确定的适用主体", "", "在施工工地设置硬质围挡，采取加压喷淋等措施，抑制扬尘产生", .duty⟩
theorem rule_54f0da2e9810_40 (e : Evidence) :
    review check_54f0da2e9810_40 e = outcome check_54f0da2e9810_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f0da2e9810_40.context = .yes ∧ e.party check_54f0da2e9810_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f0da2e9810_40.action = .yes ∧ qualification check_54f0da2e9810_40 e = .yes :=
  review_iff check_54f0da2e9810_40 e
example : tests check_54f0da2e9810_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四十七条（节选）　省有关部门应当加强与长三角区域省、直辖市以及其他相邻省的大气污染防治科研合作，组织开展或者参与防治政策、标准、措施等重大问题的联合研究，推动长三角区域在节能减排、产业准入和淘汰、机动车船大气污染物排放、在用机动车船检验方法和排放限值、机动车船用燃油等方面环境政策、标准、措施的统一。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54f0da2e9810_47 : Rule :=
  ⟨"省有关部门", "省有关部门", "", "加强与长三角区域省、直辖市以及其他相邻省的大气污染防治科研合作，组织开展或者参与防治政策、标准、措施等重大问题的联合研究，推动长三角区域在节能减排、产业准入和淘汰、机动车船大气污染物排放、在用机动车船检验方法和排放限值、机动车船用燃油等方面环境政策、标准、措施的统一", .duty⟩
theorem rule_54f0da2e9810_47 (e : Evidence) :
    review check_54f0da2e9810_47 e = outcome check_54f0da2e9810_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f0da2e9810_47.context = .yes ∧ e.party check_54f0da2e9810_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f0da2e9810_47.action = .yes ∧ qualification check_54f0da2e9810_47 e = .yes :=
  review_iff check_54f0da2e9810_47 e
example : tests check_54f0da2e9810_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第十条（节选）　在遗产区内进行工程建设，应当符合大运河遗产保护规划，避开大运河水利工程遗存相关古迹、遗址，并采取对大运河遗产影响最小的施工工艺。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eba578d8fae2_10 : Rule :=
  ⟨"在遗产区内进行工程建设，", "本分句依上下文确定的适用主体", "", "符合大运河遗产保护规划，避开大运河水利工程遗存相关古迹、遗址，并采取对大运河遗产影响最小的施工工艺", .duty⟩
theorem rule_eba578d8fae2_10 (e : Evidence) :
    review check_eba578d8fae2_10 e = outcome check_eba578d8fae2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_eba578d8fae2_10.context = .yes ∧ e.party check_eba578d8fae2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eba578d8fae2_10.action = .yes ∧ qualification check_eba578d8fae2_10 e = .yes :=
  review_iff check_eba578d8fae2_10 e
example : tests check_eba578d8fae2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第二十三条（节选）　幼儿园工作人员应当品德良好，身心健康，爱护儿童，忠于职守。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c1cdcfae74b_23 : Rule :=
  ⟨"幼儿园工作人员", "幼儿园工作人员", "", "品德良好，身心健康，爱护儿童，忠于职守", .duty⟩
theorem rule_0c1cdcfae74b_23 (e : Evidence) :
    review check_0c1cdcfae74b_23 e = outcome check_0c1cdcfae74b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c1cdcfae74b_23.context = .yes ∧ e.party check_0c1cdcfae74b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c1cdcfae74b_23.action = .yes ∧ qualification check_0c1cdcfae74b_23 e = .yes :=
  review_iff check_0c1cdcfae74b_23 e
example : tests check_0c1cdcfae74b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第二十六条（节选）　幼儿园园长应当具备国家和省规定的任职条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c1cdcfae74b_26 : Rule :=
  ⟨"幼儿园园长", "本分句依上下文确定的适用主体", "", "具备国家和省规定的任职条件", .duty⟩
theorem rule_0c1cdcfae74b_26 (e : Evidence) :
    review check_0c1cdcfae74b_26 e = outcome check_0c1cdcfae74b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c1cdcfae74b_26.context = .yes ∧ e.party check_0c1cdcfae74b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c1cdcfae74b_26.action = .yes ∧ qualification check_0c1cdcfae74b_26 e = .yes :=
  review_iff check_0c1cdcfae74b_26 e
example : tests check_0c1cdcfae74b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十五条（节选）　幼儿园应当执行国家和省有关食品安全的规定，加强食品安全日常管理，保障食品安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c1cdcfae74b_35 : Rule :=
  ⟨"幼儿园", "本分句依上下文确定的适用主体", "", "执行国家和省有关食品安全的规定，加强食品安全日常管理，保障食品安全", .duty⟩
theorem rule_0c1cdcfae74b_35 (e : Evidence) :
    review check_0c1cdcfae74b_35 e = outcome check_0c1cdcfae74b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c1cdcfae74b_35.context = .yes ∧ e.party check_0c1cdcfae74b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c1cdcfae74b_35.action = .yes ∧ qualification check_0c1cdcfae74b_35 e = .yes :=
  review_iff check_0c1cdcfae74b_35 e
example : tests check_0c1cdcfae74b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第十二条（节选）　从事危险作业或者生产经营场所、设施、设备存在较大危险因素的，生产经营单位还应当制定专项安全生产管理制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5167ffa0dff_12 : Rule :=
  ⟨"从事危险作业或者生产经营场所、设施、设备存在较大危险因素的，生产经营单位还", "本分句依上下文确定的适用主体", "", "制定专项安全生产管理制度", .duty⟩
theorem rule_b5167ffa0dff_12 (e : Evidence) :
    review check_b5167ffa0dff_12 e = outcome check_b5167ffa0dff_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5167ffa0dff_12.context = .yes ∧ e.party check_b5167ffa0dff_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5167ffa0dff_12.action = .yes ∧ qualification check_b5167ffa0dff_12 e = .yes :=
  review_iff check_b5167ffa0dff_12 e
example : tests check_b5167ffa0dff_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第二十一条（节选）　生产经营单位委托其他具有专业资质的单位进行危险作业的，应当在作业前与接受委托的作业单位签订安全生产管理协议，明确各自的安全生产管理职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5167ffa0dff_21 : Rule :=
  ⟨"生产经营单位委托其他具有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与接受委托的作业单位签订安全生产管理协议，明确各自的安全生产管理职责", .duty⟩
theorem rule_b5167ffa0dff_21 (e : Evidence) :
    review check_b5167ffa0dff_21 e = outcome check_b5167ffa0dff_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5167ffa0dff_21.context = .yes ∧ e.party check_b5167ffa0dff_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5167ffa0dff_21.action = .yes ∧ qualification check_b5167ffa0dff_21 e = .yes :=
  review_iff check_b5167ffa0dff_21 e
example : tests check_b5167ffa0dff_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十五条（节选）　危险物品的生产、储存场所与居民区（楼）、学校、医院、车站、码头、商场、集贸市场等人员密集场所之间的安全距离，应当符合国家和省有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5167ffa0dff_35 : Rule :=
  ⟨"危险物品的生产、储存场所与居民区（楼）、学校、医院、车站、码头、商场、集贸市场等人员密集场所之间的安全距离，", "本分句依上下文确定的适用主体", "", "符合国家和省有关规定", .duty⟩
theorem rule_b5167ffa0dff_35 (e : Evidence) :
    review check_b5167ffa0dff_35 e = outcome check_b5167ffa0dff_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5167ffa0dff_35.context = .yes ∧ e.party check_b5167ffa0dff_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5167ffa0dff_35.action = .yes ∧ qualification check_b5167ffa0dff_35 e = .yes :=
  review_iff check_b5167ffa0dff_35 e
example : tests check_b5167ffa0dff_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十六条（节选）　负有安全生产监督管理职责的部门依法扣押、没收的危险物品，应当储存在符合安全条件的专用仓库、专用场地或者专用储存室内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5167ffa0dff_36 : Rule :=
  ⟨"负有安全生产监督管理职责的部门依法扣押、没收的危险物品，", "本分句依上下文确定的适用主体", "", "储存在符合安全条件的专用仓库、专用场地或者专用储存室内", .duty⟩
theorem rule_b5167ffa0dff_36 (e : Evidence) :
    review check_b5167ffa0dff_36 e = outcome check_b5167ffa0dff_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5167ffa0dff_36.context = .yes ∧ e.party check_b5167ffa0dff_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5167ffa0dff_36.action = .yes ∧ qualification check_b5167ffa0dff_36 e = .yes :=
  review_iff check_b5167ffa0dff_36 e
example : tests check_b5167ffa0dff_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第十四条（节选）　承包期内，承包方家庭成员中有外出务工、经商、升学、服兵役以及服刑等原因，致使承包方家庭成员实际未从事承包土地经营活动或者承包方家庭成员减少的，发包方不得收回其承包地。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_368ae3638870_14 : Rule :=
  ⟨"承包期内，承包方家庭成员中有外出务工、经商、升学、服兵役以及服刑等原因，致使承包方家庭成员实际未从事承包土地经营活动或者承包方家庭成员减少的，发包方", "本分句依上下文确定的适用主体", "", "收回其承包地", .ban⟩
theorem rule_368ae3638870_14 (e : Evidence) :
    review check_368ae3638870_14 e = outcome check_368ae3638870_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_368ae3638870_14.context = .yes ∧ e.party check_368ae3638870_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_368ae3638870_14.action = .yes ∧ qualification check_368ae3638870_14 e = .yes :=
  review_iff check_368ae3638870_14 e
example : tests check_368ae3638870_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十五条（节选）　电信业务经营者对申请办理电话卡开卡业务的用户，应当核查其相关情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45d0e196758b_15 : Rule :=
  ⟨"电信业务经营者对申请办理电话卡开卡业务的用户，", "本分句依上下文确定的适用主体", "", "核查其相关情况", .duty⟩
theorem rule_45d0e196758b_15 (e : Evidence) :
    review check_45d0e196758b_15 e = outcome check_45d0e196758b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_45d0e196758b_15.context = .yes ∧ e.party check_45d0e196758b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45d0e196758b_15.action = .yes ∧ qualification check_45d0e196758b_15 e = .yes :=
  review_iff check_45d0e196758b_15 e
example : tests check_45d0e196758b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十七条（节选）　电信业务经营者、互联网服务提供者应当加强对涉诈互联网账号、网站访问链接、应用程序以及其他涉诈信息的动态监测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45d0e196758b_27 : Rule :=
  ⟨"电信业务经营者、互联网服务提供者", "本分句依上下文确定的适用主体", "", "加强对涉诈互联网账号、网站访问链接、应用程序以及其他涉诈信息的动态监测", .duty⟩
theorem rule_45d0e196758b_27 (e : Evidence) :
    review check_45d0e196758b_27 e = outcome check_45d0e196758b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_45d0e196758b_27.context = .yes ∧ e.party check_45d0e196758b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45d0e196758b_27.action = .yes ∧ qualification check_45d0e196758b_27 e = .yes :=
  review_iff check_45d0e196758b_27 e
example : tests check_45d0e196758b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第三十一条（节选）　省公安、金融、电信等部门应当加强人工智能等新技术的应用，统筹完善本行业领域的大数据监测识别反制技术措施，加强涉诈用户信息交叉核验，建立有关涉诈异常信息、活动的监测识别、动态封堵和处置机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45d0e196758b_31 : Rule :=
  ⟨"省公安、金融、电信等部门", "省公安、金融、电信等部门", "", "加强人工智能等新技术的应用，统筹完善本行业领域的大数据监测识别反制技术措施，加强涉诈用户信息交叉核验，建立有关涉诈异常信息、活动的监测识别、动态封堵和处置机制", .duty⟩
theorem rule_45d0e196758b_31 (e : Evidence) :
    review check_45d0e196758b_31 e = outcome check_45d0e196758b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_45d0e196758b_31.context = .yes ∧ e.party check_45d0e196758b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45d0e196758b_31.action = .yes ∧ qualification check_45d0e196758b_31 e = .yes :=
  review_iff check_45d0e196758b_31 e
example : tests check_45d0e196758b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十三条（节选）　企业、实行企业化管理的事业单位、社会组织应当建立平等协商和集体合同制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685ed0246023_13 : Rule :=
  ⟨"企业、实行企业化管理的事业单位、社会组织", "企业、实行企业化管理的事业单位、社会组织", "", "建立平等协商和集体合同制度", .duty⟩
theorem rule_685ed0246023_13 (e : Evidence) :
    review check_685ed0246023_13 e = outcome check_685ed0246023_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_685ed0246023_13.context = .yes ∧ e.party check_685ed0246023_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685ed0246023_13.action = .yes ∧ qualification check_685ed0246023_13 e = .yes :=
  review_iff check_685ed0246023_13 e
example : tests check_685ed0246023_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第三条（节选）　县级以上人民政府应当加强对消费者权益保护工作的领导，建立健全协调机制，研究、解决消费者权益保护工作中的重大问题，督促有关行政管理部门做好消费者权益保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e24f15f4f76_3 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对消费者权益保护工作的领导，建立健全协调机制，研究、解决消费者权益保护工作中的重大问题，督促有关行政管理部门做好消费者权益保护工作", .duty⟩
theorem rule_6e24f15f4f76_3 (e : Evidence) :
    review check_6e24f15f4f76_3 e = outcome check_6e24f15f4f76_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e24f15f4f76_3.context = .yes ∧ e.party check_6e24f15f4f76_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e24f15f4f76_3.action = .yes ∧ qualification check_6e24f15f4f76_3 e = .yes :=
  review_iff check_6e24f15f4f76_3 e
example : tests check_6e24f15f4f76_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第十七条（节选）　因美容医疗机构责任导致医疗美容达不到约定效果或者消费者容貌受损的，美容医疗机构应当根据消费者的要求退还费用或者重作，并依法赔偿损失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e24f15f4f76_17 : Rule :=
  ⟨"因美容医疗机构责任导致医疗美容达不到约定效果或者消费者容貌受损的", "美容医疗机构", "", "根据消费者的要求退还费用或者重作，并依法赔偿损失", .duty⟩
theorem rule_6e24f15f4f76_17 (e : Evidence) :
    review check_6e24f15f4f76_17 e = outcome check_6e24f15f4f76_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e24f15f4f76_17.context = .yes ∧ e.party check_6e24f15f4f76_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e24f15f4f76_17.action = .yes ∧ qualification check_6e24f15f4f76_17 e = .yes :=
  review_iff check_6e24f15f4f76_17 e
example : tests check_6e24f15f4f76_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第十三条（节选）　血站应当为献血者提供安全、卫生、便利的条件和良好的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_652dc64df345_13 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "为献血者提供安全、卫生、便利的条件和良好的服务", .duty⟩
theorem rule_652dc64df345_13 (e : Evidence) :
    review check_652dc64df345_13 e = outcome check_652dc64df345_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_652dc64df345_13.context = .yes ∧ e.party check_652dc64df345_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_652dc64df345_13.action = .yes ∧ qualification check_652dc64df345_13 e = .yes :=
  review_iff check_652dc64df345_13 e
example : tests check_652dc64df345_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十八条（节选）　瓦斯矿井必须严格执行瓦斯检测制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_faaa796157c7_18 : Rule :=
  ⟨"瓦斯矿井", "本分句依上下文确定的适用主体", "", "严格执行瓦斯检测制度", .duty⟩
theorem rule_faaa796157c7_18 (e : Evidence) :
    review check_faaa796157c7_18 e = outcome check_faaa796157c7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_faaa796157c7_18.context = .yes ∧ e.party check_faaa796157c7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faaa796157c7_18.action = .yes ∧ qualification check_faaa796157c7_18 e = .yes :=
  review_iff check_faaa796157c7_18 e
example : tests check_faaa796157c7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十五条（节选）　从事矿山开采和矿山采掘施工的单位应当具备法律、行政法规和国家标准或者行业标准规定的安全生产条件，并按规定向省安全生产监督管理部门申领《安全生产许可证》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_faaa796157c7_25 : Rule :=
  ⟨"从事矿山开采和矿山采掘施工的单位", "从事矿山开采和矿山采掘施工的单位", "", "具备法律、行政法规和国家标准或者行业标准规定的安全生产条件，并按规定向省安全生产监督管理部门申领《安全生产许可证》", .duty⟩
theorem rule_faaa796157c7_25 (e : Evidence) :
    review check_faaa796157c7_25 e = outcome check_faaa796157c7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_faaa796157c7_25.context = .yes ∧ e.party check_faaa796157c7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faaa796157c7_25.action = .yes ∧ qualification check_faaa796157c7_25 e = .yes :=
  review_iff check_faaa796157c7_25 e
example : tests check_faaa796157c7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第五十三条（节选）　公安机关交通管理部门接到交通事故报警后，应当立即派交通警察赶赴现场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8466f6c8c5a3_53 : Rule :=
  ⟨"公安机关交通管理部门接到交通事故报警后，", "本分句依上下文确定的适用主体", "立即", "派交通警察赶赴现场", .duty⟩
theorem rule_8466f6c8c5a3_53 (e : Evidence) :
    review check_8466f6c8c5a3_53 e = outcome check_8466f6c8c5a3_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_53.context = .yes ∧ e.party check_8466f6c8c5a3_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_53.action = .yes ∧ qualification check_8466f6c8c5a3_53 e = .yes :=
  review_iff check_8466f6c8c5a3_53 e
example : tests check_8466f6c8c5a3_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六十七条（节选）　公安机关交通管理部门执法执勤实行机动巡逻与定点执勤相结合的方式，对辖区事故多发、交通状况复杂等重点路段，应当重点巡逻或者定点执勤。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8466f6c8c5a3_67 : Rule :=
  ⟨"公安机关交通管理部门执法执勤实行机动巡逻与定点执勤相结合的方式，对辖区事故多发、交通状况复杂等重点路段，", "本分句依上下文确定的适用主体", "", "重点巡逻或者定点执勤", .duty⟩
theorem rule_8466f6c8c5a3_67 (e : Evidence) :
    review check_8466f6c8c5a3_67 e = outcome check_8466f6c8c5a3_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_67.context = .yes ∧ e.party check_8466f6c8c5a3_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_67.action = .yes ∧ qualification check_8466f6c8c5a3_67 e = .yes :=
  review_iff check_8466f6c8c5a3_67 e
example : tests check_8466f6c8c5a3_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八十八条（节选）　公路客运车辆超过核定乘员、货运机动车超过核定载质量的，公安机关交通管理部门依法扣留机动车后，驾驶人应当将超载的乘车人转运、将超载的货物卸载；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8466f6c8c5a3_88 : Rule :=
  ⟨"公路客运车辆超过核定乘员、货运机动车超过核定载质量的，公安机关交通管理部门依法扣留机动车后，驾驶人", "本分句依上下文确定的适用主体", "", "将超载的乘车人转运、将超载的货物卸载", .duty⟩
theorem rule_8466f6c8c5a3_88 (e : Evidence) :
    review check_8466f6c8c5a3_88 e = outcome check_8466f6c8c5a3_88.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_88.context = .yes ∧ e.party check_8466f6c8c5a3_88.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_88.action = .yes ∧ qualification check_8466f6c8c5a3_88 e = .yes :=
  review_iff check_8466f6c8c5a3_88 e
example : tests check_8466f6c8c5a3_88 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第三十二条（节选）　作出责令接受家庭教育指导决定的公安机关、人民检察院、人民法院可以会同教育行政部门和妇女联合会，委托有关学校、家庭教育指导服务中心或者站点等对父母或者其他监护人进行家庭教育指导。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_454992841977_32 : Rule :=
  ⟨"作出责令接受家庭教育指导决定的公安机关、人民检察院、人民法院", "作出责令接受家庭教育指导决定的公安机关、人民检察院、人民法院", "", "会同教育行政部门和妇女联合会，委托有关学校、家庭教育指导服务中心或者站点等对父母或者其他监护人进行家庭教育指导", .choice⟩
theorem rule_454992841977_32 (e : Evidence) :
    review check_454992841977_32 e = outcome check_454992841977_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_454992841977_32.context = .yes ∧ e.party check_454992841977_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454992841977_32.action = .yes ∧ qualification check_454992841977_32 e = .yes :=
  review_iff check_454992841977_32 e
example : tests check_454992841977_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十五条（节选）　用人单位或者劳动者对健康体检结果有疑问的，经协商可以进行复检、补检。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14fe127ce9b8_65 : Rule :=
  ⟨"用人单位或者劳动者对健康体检结果有疑问的，经协商", "本分句依上下文确定的适用主体", "", "进行复检、补检", .choice⟩
theorem rule_14fe127ce9b8_65 (e : Evidence) :
    review check_14fe127ce9b8_65 e = outcome check_14fe127ce9b8_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_14fe127ce9b8_65.context = .yes ∧ e.party check_14fe127ce9b8_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14fe127ce9b8_65.action = .yes ∧ qualification check_14fe127ce9b8_65 e = .yes :=
  review_iff check_14fe127ce9b8_65 e
example : tests check_14fe127ce9b8_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第五条（节选）　县级以上人民政府应当组织同级兵役机关、公安、卫生、教育、财政、民政、劳动保障、交通等部门成立征兵办公室，并配备相应的征兵工作人员，负责办理本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_639556777e20_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织同级兵役机关、公安、卫生、教育、财政、民政、劳动保障、交通等部门成立征兵办公室，并配备相应的征兵工作人员，负责办理本行政区域的征兵工作", .duty⟩
theorem rule_639556777e20_5 (e : Evidence) :
    review check_639556777e20_5 e = outcome check_639556777e20_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_639556777e20_5.context = .yes ∧ e.party check_639556777e20_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_639556777e20_5.action = .yes ∧ qualification check_639556777e20_5 e = .yes :=
  review_iff check_639556777e20_5 e
example : tests check_639556777e20_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当对应征公民进行体格目测、病史调查和政治文化素质审查，择优确定当年预定征集的对象，并寄发预征对象通知书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_639556777e20_16 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "", "对应征公民进行体格目测、病史调查和政治文化素质审查，择优确定当年预定征集的对象，并寄发预征对象通知书", .duty⟩
theorem rule_639556777e20_16 (e : Evidence) :
    review check_639556777e20_16 e = outcome check_639556777e20_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_639556777e20_16.context = .yes ∧ e.party check_639556777e20_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_639556777e20_16.action = .yes ∧ qualification check_639556777e20_16 e = .yes :=
  review_iff check_639556777e20_16 e
example : tests check_639556777e20_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第九条（节选）　建设单位应当依照法律、法规的规定以及合同的约定，承担保修期内房屋的保修和治理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3386188d33d6_9 : Rule :=
  ⟨"建设单位", "建设单位", "", "依照法律、法规的规定以及合同的约定，承担保修期内房屋的保修和治理责任", .duty⟩
theorem rule_3386188d33d6_9 (e : Evidence) :
    review check_3386188d33d6_9 e = outcome check_3386188d33d6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3386188d33d6_9.context = .yes ∧ e.party check_3386188d33d6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3386188d33d6_9.action = .yes ∧ qualification check_3386188d33d6_9 e = .yes :=
  review_iff check_3386188d33d6_9 e
example : tests check_3386188d33d6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十七条（节选）　对受到工程建设影响出现明显裂缝、变形、不均匀沉降等异常现象的房屋，建设单位应当委托房屋安全鉴定机构进行房屋安全鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3386188d33d6_17 : Rule :=
  ⟨"对受到工程建设影响出现明显裂缝、变形、不均匀沉降等异常现象的房屋", "建设单位", "", "委托房屋安全鉴定机构进行房屋安全鉴定", .duty⟩
theorem rule_3386188d33d6_17 (e : Evidence) :
    review check_3386188d33d6_17 e = outcome check_3386188d33d6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3386188d33d6_17.context = .yes ∧ e.party check_3386188d33d6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3386188d33d6_17.action = .yes ∧ qualification check_3386188d33d6_17 e = .yes :=
  review_iff check_3386188d33d6_17 e
example : tests check_3386188d33d6_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十一条（节选）　长三角区域社会保障卡持卡人可以按照规定持社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b730631ccdc_11 : Rule :=
  ⟨"长三角区域社会保障卡持卡人", "本分句依上下文确定的适用主体", "", "按照规定持社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务", .choice⟩
theorem rule_5b730631ccdc_11 (e : Evidence) :
    review check_5b730631ccdc_11 e = outcome check_5b730631ccdc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b730631ccdc_11.context = .yes ∧ e.party check_5b730631ccdc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b730631ccdc_11.action = .yes ∧ qualification check_5b730631ccdc_11 e = .yes :=
  review_iff check_5b730631ccdc_11 e
example : tests check_5b730631ccdc_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第二十六条（节选）　利用财政性资金或者国有资本购置、建设大型科学仪器设施的，应当在保障安全规范的前提下，为科研机构、高等院校、企业等开展创新活动提供共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8874c67ea657_26 : Rule :=
  ⟨"利用财政性资金或者国有资本购置、建设大型科学仪器设施的，", "本分句依上下文确定的适用主体", "", "在保障安全规范的前提下，为科研机构、高等院校、企业等开展创新活动提供共享服务", .duty⟩
theorem rule_8874c67ea657_26 (e : Evidence) :
    review check_8874c67ea657_26 e = outcome check_8874c67ea657_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874c67ea657_26.context = .yes ∧ e.party check_8874c67ea657_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874c67ea657_26.action = .yes ∧ qualification check_8874c67ea657_26 e = .yes :=
  review_iff check_8874c67ea657_26 e
example : tests check_8874c67ea657_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十三条（节选）　对危害文物保护单位安全、污染文物保护单位及其环境、破坏文物保护单位历史风貌的已建设施、建筑物、构筑物，文物保护单位所在地县（市、区）人民政府应当责令限期治理或者依法拆迁。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50e39c7537f2_23 : Rule :=
  ⟨"对危害文物保护单位安全、污染文物保护单位及其环境、破坏文物保护单位历史风貌的已建设施、建筑物、构筑物", "文物保护单位所在地县（市、区）人民政府", "", "责令限期治理或者依法拆迁", .duty⟩
theorem rule_50e39c7537f2_23 (e : Evidence) :
    review check_50e39c7537f2_23 e = outcome check_50e39c7537f2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39c7537f2_23.context = .yes ∧ e.party check_50e39c7537f2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39c7537f2_23.action = .yes ∧ qualification check_50e39c7537f2_23 e = .yes :=
  review_iff check_50e39c7537f2_23 e
example : tests check_50e39c7537f2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第十三条（节选）　利用自然资源开发旅游项目的，应当加强对自然资源和生物多样性的保护，保障资源的可持续利用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41aaf2065c3f_13 : Rule :=
  ⟨"利用自然资源开发旅游项目的，", "本分句依上下文确定的适用主体", "", "加强对自然资源和生物多样性的保护，保障资源的可持续利用", .duty⟩
theorem rule_41aaf2065c3f_13 (e : Evidence) :
    review check_41aaf2065c3f_13 e = outcome check_41aaf2065c3f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_41aaf2065c3f_13.context = .yes ∧ e.party check_41aaf2065c3f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41aaf2065c3f_13.action = .yes ∧ qualification check_41aaf2065c3f_13 e = .yes :=
  review_iff check_41aaf2065c3f_13 e
example : tests check_41aaf2065c3f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第十八条（节选）　农业农村主管部门应当做好指导和服务工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd402b52b1fa_18 : Rule :=
  ⟨"农业农村主管部门", "农业农村主管部门", "", "做好指导和服务工作", .duty⟩
theorem rule_cd402b52b1fa_18 (e : Evidence) :
    review check_cd402b52b1fa_18 e = outcome check_cd402b52b1fa_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd402b52b1fa_18.context = .yes ∧ e.party check_cd402b52b1fa_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd402b52b1fa_18.action = .yes ∧ qualification check_cd402b52b1fa_18 e = .yes :=
  review_iff check_cd402b52b1fa_18 e
example : tests check_cd402b52b1fa_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十二条（节选）　旅馆、宾馆、酒店、民宿、客栈等住宿经营者接待未成年人入住时，应当查验未成年人身份，询问并如实记录未成年人的父母或者其他监护人的联系方式、同住人员身份关系等情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccccba7c81f0_32 : Rule :=
  ⟨"旅馆、宾馆、酒店、民宿、客栈等住宿经营者接待未成年人入住时，", "本分句依上下文确定的适用主体", "", "查验未成年人身份，询问并如实记录未成年人的父母或者其他监护人的联系方式、同住人员身份关系等情况", .duty⟩
theorem rule_ccccba7c81f0_32 (e : Evidence) :
    review check_ccccba7c81f0_32 e = outcome check_ccccba7c81f0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccccba7c81f0_32.context = .yes ∧ e.party check_ccccba7c81f0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccccba7c81f0_32.action = .yes ∧ qualification check_ccccba7c81f0_32 e = .yes :=
  review_iff check_ccccba7c81f0_32 e
example : tests check_ccccba7c81f0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第三十六条（节选）　县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设等部门，应当依照《浙江省公共数据条例》的规定，共享机关运行保障相关数据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85e494e48f28_36 : Rule :=
  ⟨"县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设等部门，", "本分句依上下文确定的适用主体", "", "依照《浙江省公共数据条例》的规定，共享机关运行保障相关数据", .duty⟩
theorem rule_85e494e48f28_36 (e : Evidence) :
    review check_85e494e48f28_36 e = outcome check_85e494e48f28_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_85e494e48f28_36.context = .yes ∧ e.party check_85e494e48f28_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85e494e48f28_36.action = .yes ∧ qualification check_85e494e48f28_36 e = .yes :=
  review_iff check_85e494e48f28_36 e
example : tests check_85e494e48f28_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十五条（节选）　从事疫木加工的企业应当在每年的安全期内完成对病死松木加工和加工剩余物的集中除害处理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c7969bfd8c5_15 : Rule :=
  ⟨"从事疫木加工的企业", "从事疫木加工的企业", "", "在每年的安全期内完成对病死松木加工和加工剩余物的集中除害处理工作", .duty⟩
theorem rule_8c7969bfd8c5_15 (e : Evidence) :
    review check_8c7969bfd8c5_15 e = outcome check_8c7969bfd8c5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c7969bfd8c5_15.context = .yes ∧ e.party check_8c7969bfd8c5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c7969bfd8c5_15.action = .yes ∧ qualification check_8c7969bfd8c5_15 e = .yes :=
  review_iff check_8c7969bfd8c5_15 e
example : tests check_8c7969bfd8c5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十六条（节选）　机关、群团组织、国有企业、事业单位应当建立健全档案信息化工作机制和制度规范，规范电子文件归档和电子档案管理，按照要求开展传统载体档案数字化工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d499ecdbddb1_36 : Rule :=
  ⟨"机关、群团组织、国有企业、事业单位", "机关、群团组织、国有企业、事业单位", "", "建立健全档案信息化工作机制和制度规范，规范电子文件归档和电子档案管理，按照要求开展传统载体档案数字化工作", .duty⟩
theorem rule_d499ecdbddb1_36 (e : Evidence) :
    review check_d499ecdbddb1_36 e = outcome check_d499ecdbddb1_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d499ecdbddb1_36.context = .yes ∧ e.party check_d499ecdbddb1_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d499ecdbddb1_36.action = .yes ∧ qualification check_d499ecdbddb1_36 e = .yes :=
  review_iff check_d499ecdbddb1_36 e
example : tests check_d499ecdbddb1_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十八条（节选）　电子档案的形成和管理应当符合法律法规和国家规定有关安全、保密的要求，确保来源可靠、程序规范、要素合规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d499ecdbddb1_38 : Rule :=
  ⟨"电子档案的形成和管理", "电子档案的形成和管理", "", "符合法律法规和国家规定有关安全、保密的要求，确保来源可靠、程序规范、要素合规", .duty⟩
theorem rule_d499ecdbddb1_38 (e : Evidence) :
    review check_d499ecdbddb1_38 e = outcome check_d499ecdbddb1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d499ecdbddb1_38.context = .yes ∧ e.party check_d499ecdbddb1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d499ecdbddb1_38.action = .yes ∧ qualification check_d499ecdbddb1_38 e = .yes :=
  review_iff check_d499ecdbddb1_38 e
example : tests check_d499ecdbddb1_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第八条（节选）　检验机构从事检验服务活动，应当经国家认证认可监督管理部门或者省市场监督管理部门计量认证合格；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07db8d648960_8 : Rule :=
  ⟨"检验机构从事检验服务活动，", "本分句依上下文确定的适用主体", "", "经国家认证认可监督管理部门或者省市场监督管理部门计量认证合格", .duty⟩
theorem rule_07db8d648960_8 (e : Evidence) :
    review check_07db8d648960_8 e = outcome check_07db8d648960_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_07db8d648960_8.context = .yes ∧ e.party check_07db8d648960_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07db8d648960_8.action = .yes ∧ qualification check_07db8d648960_8 e = .yes :=
  review_iff check_07db8d648960_8 e
example : tests check_07db8d648960_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十六条（节选）　检验机构应当在计量认证合格证书有效期届满前三个月向省市场监督管理部门提出复查申请；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07db8d648960_16 : Rule :=
  ⟨"检验机构", "检验机构", "", "在计量认证合格证书有效期届满前三个月向省市场监督管理部门提出复查申请", .duty⟩
theorem rule_07db8d648960_16 (e : Evidence) :
    review check_07db8d648960_16 e = outcome check_07db8d648960_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_07db8d648960_16.context = .yes ∧ e.party check_07db8d648960_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07db8d648960_16.action = .yes ∧ qualification check_07db8d648960_16 e = .yes :=
  review_iff check_07db8d648960_16 e
example : tests check_07db8d648960_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第七条（节选）　有森林消防任务的村和自然保护区、风景名胜区、林场、森林公园、大中型水库等单位，应当按照森林消防责任制的要求，明确本单位森林消防工作的负责人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5c92af4539d_7 : Rule :=
  ⟨"有森林消防任务的村和自然保护区、风景名胜区、林场、森林公园、大中型水库等单位，", "本分句依上下文确定的适用主体", "", "按照森林消防责任制的要求，明确本单位森林消防工作的负责人", .duty⟩
theorem rule_d5c92af4539d_7 (e : Evidence) :
    review check_d5c92af4539d_7 e = outcome check_d5c92af4539d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c92af4539d_7.context = .yes ∧ e.party check_d5c92af4539d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c92af4539d_7.action = .yes ∧ qualification check_d5c92af4539d_7 e = .yes :=
  review_iff check_d5c92af4539d_7 e
example : tests check_d5c92af4539d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第九条（节选）　有森林消防任务的村应当建立群众性的森林消防组织或者成立义务森林消防队。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5c92af4539d_9 : Rule :=
  ⟨"有森林消防任务的村", "本分句依上下文确定的适用主体", "", "建立群众性的森林消防组织或者成立义务森林消防队", .duty⟩
theorem rule_d5c92af4539d_9 (e : Evidence) :
    review check_d5c92af4539d_9 e = outcome check_d5c92af4539d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c92af4539d_9.context = .yes ∧ e.party check_d5c92af4539d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c92af4539d_9.action = .yes ∧ qualification check_d5c92af4539d_9 e = .yes :=
  review_iff check_d5c92af4539d_9 e
example : tests check_d5c92af4539d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十四条（节选）　县级以上人民政府可以根据当地实际情况，公告提前或者推迟本行政区域的森林防火期，并报省森林消防指挥部备案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5c92af4539d_14 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据当地实际情况，公告提前或者推迟本行政区域的森林防火期，并报省森林消防指挥部备案", .choice⟩
theorem rule_d5c92af4539d_14 (e : Evidence) :
    review check_d5c92af4539d_14 e = outcome check_d5c92af4539d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c92af4539d_14.context = .yes ∧ e.party check_d5c92af4539d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c92af4539d_14.action = .yes ∧ qualification check_d5c92af4539d_14 e = .yes :=
  review_iff check_d5c92af4539d_14 e
example : tests check_d5c92af4539d_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二十四条（节选）　植树造林工程的设计、施工和监理，应当遵守造林技术规程，确保造林的质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c112990b7c6_24 : Rule :=
  ⟨"植树造林工程的设计、施工和监理，", "本分句依上下文确定的适用主体", "", "遵守造林技术规程，确保造林的质量", .duty⟩
theorem rule_1c112990b7c6_24 (e : Evidence) :
    review check_1c112990b7c6_24 e = outcome check_1c112990b7c6_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c112990b7c6_24.context = .yes ∧ e.party check_1c112990b7c6_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c112990b7c6_24.action = .yes ∧ qualification check_1c112990b7c6_24 e = .yes :=
  review_iff check_1c112990b7c6_24 e
example : tests check_1c112990b7c6_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第十一条（节选）　开展与残疾人权益相关的康复医疗、教育就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查、验收，应当吸收残疾人组织参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8ea50ba8504_11 : Rule :=
  ⟨"开展与残疾人权益相关的康复医疗、教育就业、文化体育、社会保障、无障碍环境建设等工作的监督、检查、验收，", "本分句依上下文确定的适用主体", "", "吸收残疾人组织参加", .duty⟩
theorem rule_b8ea50ba8504_11 (e : Evidence) :
    review check_b8ea50ba8504_11 e = outcome check_b8ea50ba8504_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8ea50ba8504_11.context = .yes ∧ e.party check_b8ea50ba8504_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8ea50ba8504_11.action = .yes ∧ qualification check_b8ea50ba8504_11 e = .yes :=
  review_iff check_b8ea50ba8504_11 e
example : tests check_b8ea50ba8504_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十五条（节选）　火化遗体应当凭医院出具的死亡通知书或者公安部门出具的死亡证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5d48e7916ba_15 : Rule :=
  ⟨"火化遗体", "本分句依上下文确定的适用主体", "", "凭医院出具的死亡通知书或者公安部门出具的死亡证明", .duty⟩
theorem rule_a5d48e7916ba_15 (e : Evidence) :
    review check_a5d48e7916ba_15 e = outcome check_a5d48e7916ba_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d48e7916ba_15.context = .yes ∧ e.party check_a5d48e7916ba_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d48e7916ba_15.action = .yes ∧ qualification check_a5d48e7916ba_15 e = .yes :=
  review_iff check_a5d48e7916ba_15 e
example : tests check_a5d48e7916ba_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十六条（节选）　遗体需要在火化殡仪馆保存的，应当办理手续，保存期限一般不超过７天；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5d48e7916ba_16 : Rule :=
  ⟨"遗体需要在火化殡仪馆保存的，", "本分句依上下文确定的适用主体", "", "办理手续，保存期限一般不超过７天", .duty⟩
theorem rule_a5d48e7916ba_16 (e : Evidence) :
    review check_a5d48e7916ba_16 e = outcome check_a5d48e7916ba_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d48e7916ba_16.context = .yes ∧ e.party check_a5d48e7916ba_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d48e7916ba_16.action = .yes ∧ qualification check_a5d48e7916ba_16 e = .yes :=
  review_iff check_a5d48e7916ba_16 e
example : tests check_a5d48e7916ba_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三条（节选）　气象工作应当把公益性气象服务放在首位，加强气象灾害的监测、预警和气候变化的研究，提高全社会气象防灾减灾能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7934e130489a_3 : Rule :=
  ⟨"气象工作", "气象工作", "", "把公益性气象服务放在首位，加强气象灾害的监测、预警和气候变化的研究，提高全社会气象防灾减灾能力", .duty⟩
theorem rule_7934e130489a_3 (e : Evidence) :
    review check_7934e130489a_3 e = outcome check_7934e130489a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7934e130489a_3.context = .yes ∧ e.party check_7934e130489a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7934e130489a_3.action = .yes ∧ qualification check_7934e130489a_3 e = .yes :=
  review_iff check_7934e130489a_3 e
example : tests check_7934e130489a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二十条（节选）　雷电灾害防护装置设计审核、竣工验收和检测档案应当纳入建设档案管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7934e130489a_20 : Rule :=
  ⟨"雷电灾害防护装置设计审核、竣工验收和检测档案", "雷电灾害防护装置设计审核、竣工验收和检测档案", "", "纳入建设档案管理", .duty⟩
theorem rule_7934e130489a_20 (e : Evidence) :
    review check_7934e130489a_20 e = outcome check_7934e130489a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7934e130489a_20.context = .yes ∧ e.party check_7934e130489a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7934e130489a_20.action = .yes ∧ qualification check_7934e130489a_20 e = .yes :=
  review_iff check_7934e130489a_20 e
example : tests check_7934e130489a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三十八条（节选）　从事人工影响天气作业的单位，应当符合省气象主管机构规定的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7934e130489a_38 : Rule :=
  ⟨"从事人工影响天气作业的单位，", "本分句依上下文确定的适用主体", "", "符合省气象主管机构规定的条件", .duty⟩
theorem rule_7934e130489a_38 (e : Evidence) :
    review check_7934e130489a_38 e = outcome check_7934e130489a_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7934e130489a_38.context = .yes ∧ e.party check_7934e130489a_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7934e130489a_38.action = .yes ∧ qualification check_7934e130489a_38 e = .yes :=
  review_iff check_7934e130489a_38 e
example : tests check_7934e130489a_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二十三条（节选）　机场、港口、车站、景区、学校、医院、大型商场、文化体育场（馆）、宾馆、饭店等公共场所以及其他人员密集场所的经营、管理单位，应当通过电子显示装置、广播等途径及时向公众传播气象灾害预警信号和应急防御指南。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97c2d006f5e4_23 : Rule :=
  ⟨"机场、港口、车站、景区、学校、医院、大型商场、文化体育场（馆）、宾馆、饭店等公共场所以及其他人员密集场所的经营、管理单位，", "本分句依上下文确定的适用主体", "", "通过电子显示装置、广播等途径及时向公众传播气象灾害预警信号和应急防御指南", .duty⟩
theorem rule_97c2d006f5e4_23 (e : Evidence) :
    review check_97c2d006f5e4_23 e = outcome check_97c2d006f5e4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_97c2d006f5e4_23.context = .yes ∧ e.party check_97c2d006f5e4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97c2d006f5e4_23.action = .yes ∧ qualification check_97c2d006f5e4_23 e = .yes :=
  review_iff check_97c2d006f5e4_23 e
example : tests check_97c2d006f5e4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第十八条（节选）　《内河船舶综合证书》应当同时采用电子证书和纸质证书形式，电子证书与纸质证书具有同等法律效力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b99909327e05_18 : Rule :=
  ⟨"《内河船舶综合证书》", "本分句依上下文确定的适用主体", "", "同时采用电子证书和纸质证书形式，电子证书与纸质证书具有同等法律效力", .duty⟩
theorem rule_b99909327e05_18 (e : Evidence) :
    review check_b99909327e05_18 e = outcome check_b99909327e05_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b99909327e05_18.context = .yes ∧ e.party check_b99909327e05_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b99909327e05_18.action = .yes ∧ qualification check_b99909327e05_18 e = .yes :=
  review_iff check_b99909327e05_18 e
example : tests check_b99909327e05_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十二条（节选）　船长在船舶遇险时，应当组织船员和船舶上其他人员自救；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b99909327e05_22 : Rule :=
  ⟨"船长在船舶遇险时，", "本分句依上下文确定的适用主体", "", "组织船员和船舶上其他人员自救", .duty⟩
theorem rule_b99909327e05_22 (e : Evidence) :
    review check_b99909327e05_22 e = outcome check_b99909327e05_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b99909327e05_22.context = .yes ∧ e.party check_b99909327e05_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b99909327e05_22.action = .yes ∧ qualification check_b99909327e05_22 e = .yes :=
  review_iff check_b99909327e05_22 e
example : tests check_b99909327e05_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第三十四条（节选）　船舶应当服从海事管理机构、交通运输主管部门工作人员的指挥和调度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b99909327e05_34 : Rule :=
  ⟨"船舶", "本分句依上下文确定的适用主体", "", "服从海事管理机构、交通运输主管部门工作人员的指挥和调度", .duty⟩
theorem rule_b99909327e05_34 (e : Evidence) :
    review check_b99909327e05_34 e = outcome check_b99909327e05_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b99909327e05_34.context = .yes ∧ e.party check_b99909327e05_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b99909327e05_34.action = .yes ∧ qualification check_b99909327e05_34 e = .yes :=
  review_iff check_b99909327e05_34 e
example : tests check_b99909327e05_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
