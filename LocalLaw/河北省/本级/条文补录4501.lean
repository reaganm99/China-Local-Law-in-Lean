import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十条（节选）　省人民政府价格主管部门制定或者调整供水价格，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_2d3df403292f_30 : Rule := ⟨"省人民政府价格主管部门制定或者调整供水价格，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_2d3df403292f_30 (e : Evidence) : review check_2d3df403292f_30 e = .met ↔ inOrder check_2d3df403292f_30 e :=
  ordered_iff check_2d3df403292f_30 e
example : tests check_2d3df403292f_30 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第九条（节选）　城市地下管网综合规划和地下管线专项规划报设区的市、县（市）人民政府批准后实施。
报批后单项程序核对
-/
def check_18369956bb4f_9 : Rule := ⟨"城市地下管网综合规划和地下管线专项规划", "报", "设区的市、县（市）人民政府", .approval, .implement, none⟩
theorem rule_18369956bb4f_9 (e : Evidence) : review check_18369956bb4f_9 e = .met ↔ inOrder check_18369956bb4f_9 e :=
  ordered_iff check_18369956bb4f_9 e
example : tests check_18369956bb4f_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第十八条（节选）　省人民政府教育行政部门会同发展和改革、财政、住房和城乡建设、人力资源和社会保障等有关部门制定本省义务教育阶段的办学标准，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_f9114d1f9da8_18 : Rule := ⟨"省人民政府教育行政部门会同发展和改革、财政、住房和城乡建设、人力资源和社会保障等有关部门制定本省义务教育阶段的办学标准，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_f9114d1f9da8_18 (e : Evidence) : review check_f9114d1f9da8_18 e = .met ↔ inOrder check_f9114d1f9da8_18 e :=
  ordered_iff check_f9114d1f9da8_18 e
example : tests check_f9114d1f9da8_18 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十二条（节选）　省人民政府水行政主管部门应当会同有关部门定期开展区域地下水资源调查评价，划定地下水禁止开采区或者限制开采区，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_68cbbe0d7045_22 : Rule := ⟨"省人民政府水行政主管部门应当会同有关部门定期开展区域地下水资源调查评价，划定地下水禁止开采区或者限制开采区，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_68cbbe0d7045_22 (e : Evidence) : review check_68cbbe0d7045_22 e = .met ↔ inOrder check_68cbbe0d7045_22 e :=
  ordered_iff check_68cbbe0d7045_22 e
example : tests check_68cbbe0d7045_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第九条（节选）　县级以上人民政府自然资源主管部门会同其他有关部门，根据国家和上一级人民政府的基础测绘规划和实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_cd176c1254da_9 : Rule := ⟨"县级以上人民政府自然资源主管部门会同其他有关部门，根据国家和上一级人民政府的基础测绘规划和实际情况，组织编制本行政区域的基础测绘规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_cd176c1254da_9 (e : Evidence) : review check_cd176c1254da_9 e = .met ↔ inOrder check_cd176c1254da_9 e :=
  ordered_iff check_cd176c1254da_9 e
example : tests check_cd176c1254da_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第十三条（节选）　乡（镇）行政区域界线的标准画法图，由省人民政府民政部门和自然资源主管部门拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_cd176c1254da_13 : Rule := ⟨"乡（镇）行政区域界线的标准画法图，由省人民政府民政部门和自然资源主管部门拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_cd176c1254da_13 (e : Evidence) : review check_cd176c1254da_13 e = .met ↔ inOrder check_cd176c1254da_13 e :=
  ordered_iff check_cd176c1254da_13 e
example : tests check_cd176c1254da_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三十条（节选）　矿产资源开发规划，由计划部门根据国民经济和社会发展规划，组织地质矿产主管部门和有关工业主管部门编制，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_b5e7776a47e1_30 : Rule := ⟨"矿产资源开发规划，由计划部门根据国民经济和社会发展规划，组织地质矿产主管部门和有关工业主管部门编制，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_b5e7776a47e1_30 (e : Evidence) : review check_b5e7776a47e1_30 e = .met ↔ inOrder check_b5e7776a47e1_30 e :=
  ordered_iff check_b5e7776a47e1_30 e
example : tests check_b5e7776a47e1_30 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第九条（节选）　省人民政府地震工作主管部门根据全国地震监测台网总体规划和本行政区域地震监测预报实际情况，制定省级地震监测台网规划，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_61f683a2d737_9 : Rule := ⟨"省人民政府地震工作主管部门根据全国地震监测台网总体规划和本行政区域地震监测预报实际情况，制定省级地震监测台网规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_61f683a2d737_9 (e : Evidence) : review check_61f683a2d737_9 e = .met ↔ inOrder check_61f683a2d737_9 e :=
  ordered_iff check_61f683a2d737_9 e
example : tests check_61f683a2d737_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第九条（节选）　自然保护区管理机构组织编制自然保护区总体规划，总体规划应当与国土空间规划相衔接，并按照程序报有权批准机关批准后实施，
报批后单项程序核对
-/
def check_98953e5f8e97_9 : Rule := ⟨"自然保护区管理机构组织编制自然保护区总体规划，总体规划应当与国土空间规划相衔接，并按照程序", "报", "有权批准机关", .approval, .implement, none⟩
theorem rule_98953e5f8e97_9 (e : Evidence) : review check_98953e5f8e97_9 e = .met ↔ inOrder check_98953e5f8e97_9 e :=
  ordered_iff check_98953e5f8e97_9 e
example : tests check_98953e5f8e97_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
