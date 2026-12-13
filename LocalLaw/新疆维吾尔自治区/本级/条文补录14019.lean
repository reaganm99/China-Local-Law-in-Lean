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

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十二条（节选）　作出批准决定的，应当在批准之日起五日内向自治区人民政府宗教事务部门备案。
分句条件义务
-/
def check_bffa01816302_42 : Branch := ⟨.d, "作出批准决定的", "", "在批准之日起五日内向自治区人民政府宗教事务部门备案", ""⟩
theorem rule_bffa01816302_42 (e) :
    evaluate check_bffa01816302_42 e = .opposed ↔ Violated check_bffa01816302_42 e :=
  conflict_iff _ _
example : tests check_bffa01816302_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十四条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_bffa01816302_54 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物"⟩
theorem rule_bffa01816302_54 (e) :
    evaluate check_bffa01816302_54 e = .opposed ↔ Violated check_bffa01816302_54 e :=
  conflict_iff _ _
example : tests check_bffa01816302_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十九条（节选）　包装销售的农产品有分级标准的，应当标明质量等级；
分句条件义务
-/
def check_45f2a7fda67e_19 : Branch := ⟨.d, "包装销售的农产品有分级标准的", "", "标明质量等级", ""⟩
theorem rule_45f2a7fda67e_19 (e) :
    evaluate check_45f2a7fda67e_19 e = .opposed ↔ Violated check_45f2a7fda67e_19 e :=
  conflict_iff _ _
example : tests check_45f2a7fda67e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十二条（节选）　不具备提供条件的，应当说明理由。
分句条件义务
-/
def check_4d2536d2ddb1_12 : Branch := ⟨.d, "不具备提供条件的", "", "说明理由", ""⟩
theorem rule_4d2536d2ddb1_12 (e) :
    evaluate check_4d2536d2ddb1_12 e = .opposed ↔ Violated check_4d2536d2ddb1_12 e :=
  conflict_iff _ _
example : tests check_4d2536d2ddb1_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第九条（节选）　发现未成年人身心健康或者其他合法权益受到侵害、疑似受到侵害、行为或者情绪异常的，应当采取保护措施；
分句条件义务
-/
def check_5206f77c34a1_9 : Branch := ⟨.d, "发现未成年人身心健康或者其他合法权益受到侵害、疑似受到侵害、行为或者情绪异常的", "", "采取保护措施", ""⟩
theorem rule_5206f77c34a1_9 (e) :
    evaluate check_5206f77c34a1_9 e = .opposed ↔ Violated check_5206f77c34a1_9 e :=
  conflict_iff _ _
example : tests check_5206f77c34a1_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十一条（节选）　对材料不齐全的，应当一次性告知需要补充的材料。
分句条件义务
-/
def check_d4995dd07292_21 : Branch := ⟨.d, "对材料不齐全的", "", "一次性告知需要补充的材料", ""⟩
theorem rule_d4995dd07292_21 (e) :
    evaluate check_d4995dd07292_21 e = .opposed ↔ Violated check_d4995dd07292_21 e :=
  conflict_iff _ _
example : tests check_d4995dd07292_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十七条（节选）　造成环境污染的，应当采取有效措施进行生态修复。
分句条件义务
-/
def check_b58c4cce1097_47 : Branch := ⟨.d, "造成环境污染的", "", "采取有效措施进行生态修复", ""⟩
theorem rule_b58c4cce1097_47 (e) :
    evaluate check_b58c4cce1097_47 e = .opposed ↔ Violated check_b58c4cce1097_47 e :=
  conflict_iff _ _
example : tests check_b58c4cce1097_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十条（节选）　未经审查批准的，不得作为矿山建设设计的依据。
分句条件禁止
-/
def check_262cd64c1084_20 : Branch := ⟨.b, "未经审查批准的", "", "作为矿山建设设计的依据", ""⟩
theorem rule_262cd64c1084_20 (e) :
    evaluate check_262cd64c1084_20 e = .opposed ↔ Violated check_262cd64c1084_20 e :=
  conflict_iff _ _
example : tests check_262cd64c1084_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十条（节选）　子女所在单位不得以年休假、探亲假等抵销护理假，不得改变护理假期间基本工资待遇。
两项禁止
-/
def check_5483536fd485_20 : Branch := ⟨.bb, "", "子女所在单位", "以年休假、探亲假等抵销护理假", "改变护理假期间基本工资待遇"⟩
theorem rule_5483536fd485_20 (e) :
    evaluate check_5483536fd485_20 e = .opposed ↔ Violated check_5483536fd485_20 e :=
  conflict_iff _ _
example : tests check_5483536fd485_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十八条（节选）　采取上述措施依法需要办理有关手续或者补偿的，应当依法补办有关手续或者补偿。
分句条件义务
-/
def check_4dbc59060259_18 : Branch := ⟨.d, "采取上述措施依法需要办理有关手续或者补偿的", "", "依法补办有关手续或者补偿", ""⟩
theorem rule_4dbc59060259_18 (e) :
    evaluate check_4dbc59060259_18 e = .opposed ↔ Violated check_4dbc59060259_18 e :=
  conflict_iff _ _
example : tests check_4dbc59060259_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
