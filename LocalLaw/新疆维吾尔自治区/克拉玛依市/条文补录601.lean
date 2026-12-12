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

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十一条（节选）　办理情况的报告经常务委员会审议后，有关机关应当根据审议意见对报告进行修改完善，印发下一次市人民代表大会会议。
分句条件义务
-/
def check_7867c84ff0fc_31 : Branch := ⟨.d, "办理情况的报告经常务委员会审议后", "有关机关", "根据审议意见对报告进行修改完善，印发下一次市人民代表大会会议", ""⟩
theorem rule_7867c84ff0fc_31 (e) :
    evaluate check_7867c84ff0fc_31 e = .opposed ↔ Violated check_7867c84ff0fc_31 e :=
  conflict_iff _ _
example : tests check_7867c84ff0fc_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十二条（节选）　会议选举时，应当设秘密写票处。
分句条件义务
-/
def check_7867c84ff0fc_42 : Branch := ⟨.d, "会议选举时", "", "设秘密写票处", ""⟩
theorem rule_7867c84ff0fc_42 (e) :
    evaluate check_7867c84ff0fc_42 e = .opposed ↔ Violated check_7867c84ff0fc_42 e :=
  conflict_iff _ _
example : tests check_7867c84ff0fc_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十一条（节选）　法规案经主任会议决定列入常务委员会会议议程的，有关的专门委员会应当将报告或者审议意见印发常务委员会会议；
分句条件义务
-/
def check_cfaec50ad22c_21 : Branch := ⟨.d, "法规案经主任会议决定列入常务委员会会议议程的", "有关的专门委员会", "将报告或者审议意见印发常务委员会会议", ""⟩
theorem rule_cfaec50ad22c_21 (e) :
    evaluate check_cfaec50ad22c_21 e = .opposed ↔ Violated check_cfaec50ad22c_21 e :=
  conflict_iff _ _
example : tests check_cfaec50ad22c_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十六条（节选）　不属于本街道职权范围内的，应当向区人大常委会报告并按照有关规定办理。
分句条件义务
-/
def check_896356ca6346_16 : Branch := ⟨.d, "不属于本街道职权范围内的", "", "向区人大常委会报告并按照有关规定办理", ""⟩
theorem rule_896356ca6346_16 (e) :
    evaluate check_896356ca6346_16 e = .opposed ↔ Violated check_896356ca6346_16 e :=
  conflict_iff _ _
example : tests check_896356ca6346_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十七条（节选）　确需修改的，应当按照法律、法规的规定执行，并按原审批和备案程序报批、备案。
条件下的两项义务
-/
def check_19c1c03c1a7a_17 : Branch := ⟨.dd, "确需修改的", "", "按照法律、法规的规定执行", "按原审批和备案程序报批、备案"⟩
theorem rule_19c1c03c1a7a_17 (e) :
    evaluate check_19c1c03c1a7a_17 e = .opposed ↔ Violated check_19c1c03c1a7a_17 e :=
  conflict_iff _ _
example : tests check_19c1c03c1a7a_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第二十六条（节选）　因城市建设需要拆除临时建设或者临时建设使用期限届满的，建设单位或者个人应当自行拆除，清场退地。
分句条件义务
-/
def check_19c1c03c1a7a_26 : Branch := ⟨.d, "因城市建设需要拆除临时建设或者临时建设使用期限届满的", "建设单位或者个人", "自行拆除，清场退地", ""⟩
theorem rule_19c1c03c1a7a_26 (e) :
    evaluate check_19c1c03c1a7a_26 e = .opposed ↔ Violated check_19c1c03c1a7a_26 e :=
  conflict_iff _ _
example : tests check_19c1c03c1a7a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十二条（节选）　市、区人民政府实施城市道路路内停车泊位收费的，应当向社会征求意见，进行论证、听证。
分句条件义务
-/
def check_d722b24661b9_12 : Branch := ⟨.d, "市、区人民政府实施城市道路路内停车泊位收费的", "", "向社会征求意见，进行论证、听证", ""⟩
theorem rule_d722b24661b9_12 (e) :
    evaluate check_d722b24661b9_12 e = .opposed ↔ Violated check_d722b24661b9_12 e :=
  conflict_iff _ _
example : tests check_d722b24661b9_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十八条（节选）　市、区人民政府相关部门在公交线路、公共交通站点等交通管理事项的设置与调整前，应当向社会公开征求意见，并研究采纳合理化建议。
条件下的两项义务
-/
def check_d722b24661b9_18 : Branch := ⟨.dd, "市、区人民政府相关部门在公交线路、公共交通站点等交通管理事项的设置与调整前", "", "向社会公开征求意见", "研究采纳合理化建议"⟩
theorem rule_d722b24661b9_18 (e) :
    evaluate check_d722b24661b9_18 e = .opposed ↔ Violated check_d722b24661b9_18 e :=
  conflict_iff _ _
example : tests check_d722b24661b9_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十条（节选）　信用主体查询自身非公开公共信用信息的，应当出具有效身份证明；
分句条件义务
-/
def check_7d8aeb5944ad_20 : Branch := ⟨.d, "信用主体查询自身非公开公共信用信息的", "", "出具有效身份证明", ""⟩
theorem rule_7d8aeb5944ad_20 (e) :
    evaluate check_7d8aeb5944ad_20 e = .opposed ↔ Violated check_7d8aeb5944ad_20 e :=
  conflict_iff _ _
example : tests check_7d8aeb5944ad_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第三十条（节选）　向信用主体提供相关服务的，不得将该服务与信用信息采集捆绑，强迫或者变相强迫信用主体接受。
分句条件禁止
-/
def check_7d8aeb5944ad_30 : Branch := ⟨.b, "向信用主体提供相关服务的", "", "将该服务与信用信息采集捆绑，强迫或者变相强迫信用主体接受", ""⟩
theorem rule_7d8aeb5944ad_30 (e) :
    evaluate check_7d8aeb5944ad_30 e = .opposed ↔ Violated check_7d8aeb5944ad_30 e :=
  conflict_iff _ _
example : tests check_7d8aeb5944ad_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第三十五条（节选）　修复完成后，应当及时终止实施惩戒措施，并对其信用评价、失信名单等信息作相应调整。
条件下的两项义务
-/
def check_7d8aeb5944ad_35 : Branch := ⟨.dd, "修复完成后", "", "及时终止实施惩戒措施", "对其信用评价、失信名单等信息作相应调整"⟩
theorem rule_7d8aeb5944ad_35 (e) :
    evaluate check_7d8aeb5944ad_35 e = .opposed ↔ Violated check_7d8aeb5944ad_35 e :=
  conflict_iff _ _
example : tests check_7d8aeb5944ad_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
