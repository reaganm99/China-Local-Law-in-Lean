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

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第十八条（节选）　在农村公路上增设或者改造平面交叉道口的，应当保障公路通行安全，不得破坏公路路基和公路附属设施。
条件下的义务与禁止
-/
def check_be816bd445be_18 : Branch := ⟨.db, "在农村公路上增设或者改造平面交叉道口的", "", "保障公路通行安全", "破坏公路路基和公路附属设施"⟩
theorem rule_be816bd445be_18 (e) :
    evaluate check_be816bd445be_18 e = .opposed ↔ Violated check_be816bd445be_18 e :=
  conflict_iff _ _
example : tests check_be816bd445be_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第十条（节选）　因重大公共利益确需对凤凰山公园总体规划、专项规划和详细规划进行修改的，应当按程序报批，并及时向社会公布。
条件下的两项义务
-/
def check_7f17e2c29315_10 : Branch := ⟨.dd, "因重大公共利益确需对凤凰山公园总体规划、专项规划和详细规划进行修改的", "", "按程序报批", "及时向社会公布"⟩
theorem rule_7f17e2c29315_10 (e) :
    evaluate check_7f17e2c29315_10 e = .opposed ↔ Violated check_7f17e2c29315_10 e :=
  conflict_iff _ _
example : tests check_7f17e2c29315_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十五条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当予以反馈，并说明原因。
条件下的两项义务
-/
def check_125278d274f5_35 : Branch := ⟨.dd, "对有关专门委员会的重要审议意见没有采纳的", "", "予以反馈", "说明原因"⟩
theorem rule_125278d274f5_35 (e) :
    evaluate check_125278d274f5_35 e = .opposed ↔ Violated check_125278d274f5_35 e :=
  conflict_iff _ _
example : tests check_125278d274f5_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第十七条（节选）　红线宽度为15米以下的，应当合理进行绿化；
分句条件义务
-/
def check_1ee5a8e4eebe_17 : Branch := ⟨.d, "红线宽度为15米以下的", "", "合理进行绿化", ""⟩
theorem rule_1ee5a8e4eebe_17 (e) :
    evaluate check_1ee5a8e4eebe_17 e = .opposed ↔ Violated check_1ee5a8e4eebe_17 e :=
  conflict_iff _ _
example : tests check_1ee5a8e4eebe_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第四十条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_1ee5a8e4eebe_40 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_1ee5a8e4eebe_40 (e) :
    evaluate check_1ee5a8e4eebe_40 e = .opposed ↔ Violated check_1ee5a8e4eebe_40 e :=
  conflict_iff _ _
example : tests check_1ee5a8e4eebe_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第十六条（节选）　施工过程中，燃气经营者应当派专业人员现场指导。
分句条件义务
-/
def check_4d130ce14541_16 : Branch := ⟨.d, "施工过程中", "燃气经营者", "派专业人员现场指导", ""⟩
theorem rule_4d130ce14541_16 (e) :
    evaluate check_4d130ce14541_16 e = .opposed ↔ Violated check_4d130ce14541_16 e :=
  conflict_iff _ _
example : tests check_4d130ce14541_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第三十一条（节选）　餐饮、住宿、养老等行业以及学校、医院等人员密集场所使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
条件下的两项义务
-/
def check_4d130ce14541_31 : Branch := ⟨.dd, "餐饮、住宿、养老等行业以及学校、医院等人员密集场所使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_4d130ce14541_31 (e) :
    evaluate check_4d130ce14541_31 e = .opposed ↔ Violated check_4d130ce14541_31 e :=
  conflict_iff _ _
example : tests check_4d130ce14541_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十一条（节选）　设置在二层以上的，应当配置电梯或者无障碍通道。
分句条件义务
-/
def check_512b1c21eed5_11 : Branch := ⟨.d, "设置在二层以上的", "", "配置电梯或者无障碍通道", ""⟩
theorem rule_512b1c21eed5_11 (e) :
    evaluate check_512b1c21eed5_11 e = .opposed ↔ Violated check_512b1c21eed5_11 e :=
  conflict_iff _ _
example : tests check_512b1c21eed5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十七条（节选）　对未取得执业许可或者备案凭证擅自开展诊疗活动的，应当依法予以查处。
分句条件义务
-/
def check_512b1c21eed5_17 : Branch := ⟨.d, "对未取得执业许可或者备案凭证擅自开展诊疗活动的", "", "依法予以查处", ""⟩
theorem rule_512b1c21eed5_17 (e) :
    evaluate check_512b1c21eed5_17 e = .opposed ↔ Violated check_512b1c21eed5_17 e :=
  conflict_iff _ _
example : tests check_512b1c21eed5_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十条（节选）　提供服务的单位和个人应当尊重老年人的习惯，不得强制老年人使用自助式智能设备办理业务。
义务与禁止
-/
def check_512b1c21eed5_20 : Branch := ⟨.db, "", "提供服务的单位和个人", "尊重老年人的习惯", "强制老年人使用自助式智能设备办理业务"⟩
theorem rule_512b1c21eed5_20 (e) :
    evaluate check_512b1c21eed5_20 e = .opposed ↔ Violated check_512b1c21eed5_20 e :=
  conflict_iff _ _
example : tests check_512b1c21eed5_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二十一条（节选）　对确需驶入限行区域的，应当在驶入前向公安机关申请办理通行手续，并按照规定采取相应的安全防护措施。
条件下的两项义务
-/
def check_45ea263bbe27_21 : Branch := ⟨.dd, "对确需驶入限行区域的", "", "在驶入前向公安机关申请办理通行手续", "按照规定采取相应的安全防护措施"⟩
theorem rule_45ea263bbe27_21 (e) :
    evaluate check_45ea263bbe27_21 e = .opposed ↔ Violated check_45ea263bbe27_21 e :=
  conflict_iff _ _
example : tests check_45ea263bbe27_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第三十九条（节选）　未按照雨污分流要求建设的，建设单位、施工单位不得交付使用；
分句条件禁止
-/
def check_1c72648fcff6_39 : Branch := ⟨.b, "未按照雨污分流要求建设的", "建设单位、施工单位", "交付使用", ""⟩
theorem rule_1c72648fcff6_39 (e) :
    evaluate check_1c72648fcff6_39 e = .opposed ↔ Violated check_1c72648fcff6_39 e :=
  conflict_iff _ _
example : tests check_1c72648fcff6_39 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第五十条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送水行政、应急管理等有关部门。
条件下的两项义务
-/
def check_1c72648fcff6_50 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "抄送水行政、应急管理等有关部门"⟩
theorem rule_1c72648fcff6_50 (e) :
    evaluate check_1c72648fcff6_50 e = .opposed ↔ Violated check_1c72648fcff6_50 e :=
  conflict_iff _ _
example : tests check_1c72648fcff6_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第十三条（节选）　对房屋租赁进行登记、备案时，应当查验不动产权证等权属证明。
分句条件义务
-/
def check_a47651b214d0_13 : Branch := ⟨.d, "对房屋租赁进行登记、备案时", "", "查验不动产权证等权属证明", ""⟩
theorem rule_a47651b214d0_13 (e) :
    evaluate check_a47651b214d0_13 e = .opposed ↔ Violated check_a47651b214d0_13 e :=
  conflict_iff _ _
example : tests check_a47651b214d0_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第二十七条（节选）　违法建设当事人、受让人、实际使用人及相关单位应当予以配合，不得阻扰。
义务与禁止
-/
def check_a47651b214d0_27 : Branch := ⟨.db, "", "违法建设当事人、受让人、实际使用人及相关单位", "予以配合", "阻扰"⟩
theorem rule_a47651b214d0_27 (e) :
    evaluate check_a47651b214d0_27 e = .opposed ↔ Violated check_a47651b214d0_27 e :=
  conflict_iff _ _
example : tests check_a47651b214d0_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
