import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第三十六条（节选）　县级以上人民政府交通运输主管部门依据有关规定编制公路突发事件应急预案，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_1546c9175fe3_36 : Rule := ⟨"县级以上人民政府交通运输主管部门依据有关规定编制公路突发事件应急预案，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_1546c9175fe3_36 (e : Evidence) : review check_1546c9175fe3_36 e = .met ↔ inOrder check_1546c9175fe3_36 e :=
  ordered_iff check_1546c9175fe3_36 e
example : tests check_1546c9175fe3_36 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十二条（节选）　特定农产品禁止生产区的产地环境改善后，符合产地安全标准的，县级以上人民政府农业农村主管部门应当及时提出调整建议，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_a962fe5dc407_12 : Rule := ⟨"特定农产品禁止生产区的产地环境改善后，符合产地安全标准的，县级以上人民政府农业农村主管部门应当及时提出调整建议，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_a962fe5dc407_12 (e : Evidence) : review check_a962fe5dc407_12 e = .met ↔ inOrder check_a962fe5dc407_12 e :=
  ordered_iff check_a962fe5dc407_12 e
example : tests check_a962fe5dc407_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第十六条（节选）　地方土地调查成果，经本级人民政府审核，报上一级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_9f8569187095_16 : Rule := ⟨"地方土地调查成果，经本级人民政府审核，", "报", "上一级人民政府", .approval, .publicNotice, none⟩
theorem rule_9f8569187095_16 (e : Evidence) : review check_9f8569187095_16 e = .met ↔ inOrder check_9f8569187095_16 e :=
  ordered_iff check_9f8569187095_16 e
example : tests check_9f8569187095_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十二条（节选）　设区的市人民政府根据经济发展水平和实际情况，制定本行政区域被征收土地地上附着物、青苗等补偿标准，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_9f8569187095_32 : Rule := ⟨"设区的市人民政府根据经济发展水平和实际情况，制定本行政区域被征收土地地上附着物、青苗等补偿标准，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_9f8569187095_32 (e : Evidence) : review check_9f8569187095_32 e = .met ↔ inOrder check_9f8569187095_32 e :=
  ordered_iff check_9f8569187095_32 e
example : tests check_9f8569187095_32 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第四条（节选）　必须进行招标项目的具体范围和规模标准，根据实际情况需要调整的，由省人民政府发展计划行政主管部门会同有关行政主管部门，根据国家有关规定提出意见，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_a387c888d0f2_4 : Rule := ⟨"必须进行招标项目的具体范围和规模标准，根据实际情况需要调整的，由省人民政府发展计划行政主管部门会同有关行政主管部门，根据国家有关规定提出意见，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_a387c888d0f2_4 (e : Evidence) : review check_a387c888d0f2_4 e = .met ↔ inOrder check_a387c888d0f2_4 e :=
  ordered_iff check_a387c888d0f2_4 e
example : tests check_a387c888d0f2_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十二条（节选）　本省设定的蓄洪区、防洪保护区、洪泛区、行洪区的范围由省水行政主管部门在防洪规划或者防御洪水方案中划定，按规定报国务院或者省人民政府批准后予以公告。
报批后单项程序核对
-/
def check_e15fc4cfeab0_22 : Rule := ⟨"本省设定的蓄洪区、防洪保护区、洪泛区、行洪区的范围由省水行政主管部门在防洪规划或者防御洪水方案中划定，按规定", "报", "国务院或者省人民政府", .approval, .announce, none⟩
theorem rule_e15fc4cfeab0_22 (e : Evidence) : review check_e15fc4cfeab0_22 e = .met ↔ inOrder check_e15fc4cfeab0_22 e :=
  ordered_iff check_e15fc4cfeab0_22 e
example : tests check_e15fc4cfeab0_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十条（节选）　引江济淮工程水量分配方案以国家批准的多年平均调水量和引江济淮工程分市水量分配指标等为依据，由省人民政府水行政主管部门商引江济淮工程沿线设区的市人民政府制订，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_69948308459d_20 : Rule := ⟨"引江济淮工程水量分配方案以国家批准的多年平均调水量和引江济淮工程分市水量分配指标等为依据，由省人民政府水行政主管部门商引江济淮工程沿线设区的市人民政府制订，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_69948308459d_20 (e : Evidence) : review check_69948308459d_20 e = .met ↔ inOrder check_69948308459d_20 e :=
  ordered_iff check_69948308459d_20 e
example : tests check_69948308459d_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十一条（节选）　淠史杭灌区、驷马山灌区、青弋江灌区和茨淮新河、怀洪新河的抗旱供水方案，由工程管理单位编制，经征求受益地区有关设区的市、县级人民政府抗旱指挥机构意见，报省人民政府抗旱指挥机构批准后施行。
报批后单项程序核对
-/
def check_38276d6bed22_21 : Rule := ⟨"淠史杭灌区、驷马山灌区、青弋江灌区和茨淮新河、怀洪新河的抗旱供水方案，由工程管理单位编制，经征求受益地区有关设区的市、县级人民政府抗旱指挥机构意见，", "报", "省人民政府抗旱指挥机构", .approval, .commence, none⟩
theorem rule_38276d6bed22_21 (e : Evidence) : review check_38276d6bed22_21 e = .met ↔ inOrder check_38276d6bed22_21 e :=
  ordered_iff check_38276d6bed22_21 e
example : tests check_38276d6bed22_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十四条（节选）　乡镇行政区域界线的标准画法图，由省人民政府民政、自然资源部门拟订，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_90df118e1e40_14 : Rule := ⟨"乡镇行政区域界线的标准画法图，由省人民政府民政、自然资源部门拟订，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_90df118e1e40_14 (e : Evidence) : review check_90df118e1e40_14 e = .met ↔ inOrder check_90df118e1e40_14 e :=
  ordered_iff check_90df118e1e40_14 e
example : tests check_90df118e1e40_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第二十二条（节选）　省人民政府发展改革、经济和信息化等有关部门会同生态环境主管部门，按照国家规定拟定巢湖流域禁止和限制的产业、产品目录，报省人民政府批准后施行。
报批后单项程序核对
-/
def check_f2a9deaf6849_22 : Rule := ⟨"省人民政府发展改革、经济和信息化等有关部门会同生态环境主管部门，按照国家规定拟定巢湖流域禁止和限制的产业、产品目录，", "报", "省人民政府", .approval, .commence, none⟩
theorem rule_f2a9deaf6849_22 (e : Evidence) : review check_f2a9deaf6849_22 e = .met ↔ inOrder check_f2a9deaf6849_22 e :=
  ordered_iff check_f2a9deaf6849_22 e
example : tests check_f2a9deaf6849_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
