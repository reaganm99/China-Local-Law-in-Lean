import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第二十四条（节选）　委托其他单位组织学生参加校外活动的，应当签订安全保障协议。
分句条件义务
-/
def check_f3cca04da104_24 : Branch := ⟨.d, "委托其他单位组织学生参加校外活动的", "", "签订安全保障协议", ""⟩
theorem rule_f3cca04da104_24 (e) :
    evaluate check_f3cca04da104_24 e = .opposed ↔ Violated check_f3cca04da104_24 e :=
  conflict_iff _ _
example : tests check_f3cca04da104_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第三十一条（节选）　学生有特异体质、特定疾病或者其他生理、心理异常状况的，其监护人应当及时告知学校；
分句条件义务
-/
def check_f3cca04da104_31 : Branch := ⟨.d, "学生有特异体质、特定疾病或者其他生理、心理异常状况的", "其监护人", "及时告知学校", ""⟩
theorem rule_f3cca04da104_31 (e) :
    evaluate check_f3cca04da104_31 e = .opposed ↔ Violated check_f3cca04da104_31 e :=
  conflict_iff _ _
example : tests check_f3cca04da104_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第三十七条（节选）　发生学生伤害事故的，学校应当及时救助受伤害学生，并及时告知其监护人。
条件下的两项义务
-/
def check_f3cca04da104_37 : Branch := ⟨.dd, "发生学生伤害事故的", "学校", "及时救助受伤害学生", "及时告知其监护人"⟩
theorem rule_f3cca04da104_37 (e) :
    evaluate check_f3cca04da104_37 e = .opposed ↔ Violated check_f3cca04da104_37 e :=
  conflict_iff _ _
example : tests check_f3cca04da104_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第十五条（节选）　城市规划用地调整造成居住人口增加的，应当对其增加学生人数和所属区域的中小学校、幼儿园资源进行评估，并征求教育主管部门意见。
条件下的两项义务
-/
def check_ac034c418a84_15 : Branch := ⟨.dd, "城市规划用地调整造成居住人口增加的", "", "对其增加学生人数和所属区域的中小学校、幼儿园资源进行评估", "征求教育主管部门意见"⟩
theorem rule_ac034c418a84_15 (e) :
    evaluate check_ac034c418a84_15 e = .opposed ↔ Violated check_ac034c418a84_15 e :=
  conflict_iff _ _
example : tests check_ac034c418a84_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第二十六条（节选）　中小学校、幼儿园由开发建设单位配建的，自然资源和规划主管部门应当将配建中小学校、幼儿园的用地面积、建筑面积、绿地率等指标及产权归属、无偿移交等事项纳入建设用地规划条件，作为国有土地使用权出让公告内容。
分句条件义务
-/
def check_ac034c418a84_26 : Branch := ⟨.d, "中小学校、幼儿园由开发建设单位配建的", "自然资源和规划主管部门", "将配建中小学校、幼儿园的用地面积、建筑面积、绿地率等指标及产权归属、无偿移交等事项纳入建设用地规划条件，作为国有土地使用权出让公告内容", ""⟩
theorem rule_ac034c418a84_26 (e) :
    evaluate check_ac034c418a84_26 e = .opposed ↔ Violated check_ac034c418a84_26 e :=
  conflict_iff _ _
example : tests check_ac034c418a84_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十条（节选）　发展改革、工业和信息化、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、农业农村等部门编制相关规划时，应当与全域旅游发展规划相衔接，并征求文化和旅游主管部门意见。
条件下的两项义务
-/
def check_0c77b42616b3_10 : Branch := ⟨.dd, "发展改革、工业和信息化、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、农业农村等部门编制相关规划时", "", "与全域旅游发展规划相衔接", "征求文化和旅游主管部门意见"⟩
theorem rule_0c77b42616b3_10 (e) :
    evaluate check_0c77b42616b3_10 e = .opposed ↔ Violated check_0c77b42616b3_10 e :=
  conflict_iff _ _
example : tests check_0c77b42616b3_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十条（节选）　确需变更的，应当按照法定程序报经批准。
分句条件义务
-/
def check_d5c8356ed507_10 : Branch := ⟨.d, "确需变更的", "", "按照法定程序报经批准", ""⟩
theorem rule_d5c8356ed507_10 (e) :
    evaluate check_d5c8356ed507_10 e = .opposed ↔ Violated check_d5c8356ed507_10 e :=
  conflict_iff _ _
example : tests check_d5c8356ed507_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十七条（节选）　利用公园场地设施临时举办宣传、展览、演出、比赛等活动的，应当向公园管理机构提出申请，并经公园主管部门同意。
条件下的两项义务
-/
def check_d5c8356ed507_27 : Branch := ⟨.dd, "利用公园场地设施临时举办宣传、展览、演出、比赛等活动的", "", "向公园管理机构提出申请", "经公园主管部门同意"⟩
theorem rule_d5c8356ed507_27 (e) :
    evaluate check_d5c8356ed507_27 e = .opposed ↔ Violated check_d5c8356ed507_27 e :=
  conflict_iff _ _
example : tests check_d5c8356ed507_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第三十条（节选）　对违反环境噪声排放标准的，应当及时劝阻；
分句条件义务
-/
def check_d5c8356ed507_30 : Branch := ⟨.d, "对违反环境噪声排放标准的", "", "及时劝阻", ""⟩
theorem rule_d5c8356ed507_30 (e) :
    evaluate check_d5c8356ed507_30 e = .opposed ↔ Violated check_d5c8356ed507_30 e :=
  conflict_iff _ _
example : tests check_d5c8356ed507_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第七条（节选）　设置于建筑物的二层以上的，应当设置无障碍电梯。
分句条件义务
-/
def check_fcbba564cc12_7 : Branch := ⟨.d, "设置于建筑物的二层以上的", "", "设置无障碍电梯", ""⟩
theorem rule_fcbba564cc12_7 (e) :
    evaluate check_fcbba564cc12_7 e = .opposed ↔ Violated check_fcbba564cc12_7 e :=
  conflict_iff _ _
example : tests check_fcbba564cc12_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第十一条（节选）　经检测不符合质量安全标准的，应当及时采取管控措施，且不得销售。
条件下的义务与禁止
-/
def check_5e700f32e097_11 : Branch := ⟨.db, "经检测不符合质量安全标准的", "", "及时采取管控措施", "销售"⟩
theorem rule_5e700f32e097_11 (e) :
    evaluate check_5e700f32e097_11 e = .opposed ↔ Violated check_5e700f32e097_11 e :=
  conflict_iff _ _
example : tests check_5e700f32e097_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十六条（节选）　因宏观经济政策、城市片区功能发生调整等情形确需变更规划条件的，市、县（市）自然资源和规划主管部门应当组织有关部门和专家进行论证，并经原审批机关批准。
条件下的两项义务
-/
def check_ad3f4c51018f_26 : Branch := ⟨.dd, "因宏观经济政策、城市片区功能发生调整等情形确需变更规划条件的", "市、县（市）自然资源和规划主管部门", "组织有关部门和专家进行论证", "经原审批机关批准"⟩
theorem rule_ad3f4c51018f_26 (e) :
    evaluate check_ad3f4c51018f_26 e = .opposed ↔ Violated check_ad3f4c51018f_26 e :=
  conflict_iff _ _
example : tests check_ad3f4c51018f_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第十八条（节选）　对河道或者水工程设施造成损坏的，应当组织修复或者承担维修费用；
分句条件义务
-/
def check_dbc64dfbe1ad_18 : Branch := ⟨.d, "对河道或者水工程设施造成损坏的", "", "组织修复或者承担维修费用", ""⟩
theorem rule_dbc64dfbe1ad_18 (e) :
    evaluate check_dbc64dfbe1ad_18 e = .opposed ↔ Violated check_dbc64dfbe1ad_18 e :=
  conflict_iff _ _
example : tests check_dbc64dfbe1ad_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十三条（节选）　生态环境影响报告书报批前，建设单位应当征求社会公众意见，并公示生态环境影响评价结论。
条件下的两项义务
-/
def check_a155eacb85eb_13 : Branch := ⟨.dd, "生态环境影响报告书报批前", "建设单位", "征求社会公众意见", "公示生态环境影响评价结论"⟩
theorem rule_a155eacb85eb_13 (e) :
    evaluate check_a155eacb85eb_13 e = .opposed ↔ Violated check_a155eacb85eb_13 e :=
  conflict_iff _ _
example : tests check_a155eacb85eb_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十七条（节选）　餐饮经营者应当在经营场所设置节俭消费标识，不得主动向消费者提供一次性餐具。
义务与禁止
-/
def check_a155eacb85eb_17 : Branch := ⟨.db, "", "餐饮经营者", "在经营场所设置节俭消费标识", "主动向消费者提供一次性餐具"⟩
theorem rule_a155eacb85eb_17 (e) :
    evaluate check_a155eacb85eb_17 e = .opposed ↔ Violated check_a155eacb85eb_17 e :=
  conflict_iff _ _
example : tests check_a155eacb85eb_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
