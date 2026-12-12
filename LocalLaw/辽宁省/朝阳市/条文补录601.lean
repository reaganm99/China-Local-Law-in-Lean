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

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十九条（节选）　涉及多个行政管理部门权限的，应当征求相关部门的意见，并在向常务委员会会议提出法规案前做好协调工作；
条件下的两项义务
-/
def check_a4c7a87c16d3_19 : Branch := ⟨.dd, "涉及多个行政管理部门权限的", "", "征求相关部门的意见", "在向常务委员会会议提出法规案前做好协调工作"⟩
theorem rule_a4c7a87c16d3_19 (e) :
    evaluate check_a4c7a87c16d3_19 e = .opposed ↔ Violated check_a4c7a87c16d3_19 e :=
  conflict_iff _ _
example : tests check_a4c7a87c16d3_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十七条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县（市）住房和城乡建设主管部门会同同级文物主管部门批准，并依照有关法律法规的规定办理相关手续。
条件下的两项义务
-/
def check_5a7a2972cd09_27 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市、县（市）住房和城乡建设主管部门会同同级文物主管部门批准", "依照有关法律法规的规定办理相关手续"⟩
theorem rule_5a7a2972cd09_27 (e) :
    evaluate check_5a7a2972cd09_27 e = .opposed ↔ Violated check_5a7a2972cd09_27 e :=
  conflict_iff _ _
example : tests check_5a7a2972cd09_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十一条（节选）　涉及重大事件的，应当及时向县（市）区人民政府报告。
分句条件义务
-/
def check_5a7a2972cd09_31 : Branch := ⟨.d, "涉及重大事件的", "", "及时向县（市）区人民政府报告", ""⟩
theorem rule_5a7a2972cd09_31 (e) :
    evaluate check_5a7a2972cd09_31 e = .opposed ↔ Violated check_5a7a2972cd09_31 e :=
  conflict_iff _ _
example : tests check_5a7a2972cd09_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第三十三条（节选）　抢修后，现场人员应当在抢修单上签字，并共同做好热用户财产安全保障工作。
条件下的两项义务
-/
def check_61d3247671f5_33 : Branch := ⟨.dd, "抢修后", "现场人员", "在抢修单上签字", "共同做好热用户财产安全保障工作"⟩
theorem rule_61d3247671f5_33 (e) :
    evaluate check_61d3247671f5_33 e = .opposed ↔ Violated check_61d3247671f5_33 e :=
  conflict_iff _ _
example : tests check_61d3247671f5_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第七条（节选）　用于房地产开发的国有土地使用权出让或者划拨前，规划行政主管部门应当提出地块位置、使用性质、开发强度以及基础设施和公共服务设施配置等规划条件意见；
分句条件义务
-/
def check_40da93d32d88_7 : Branch := ⟨.d, "用于房地产开发的国有土地使用权出让或者划拨前", "规划行政主管部门", "提出地块位置、使用性质、开发强度以及基础设施和公共服务设施配置等规划条件意见", ""⟩
theorem rule_40da93d32d88_7 (e) :
    evaluate check_40da93d32d88_7 e = .opposed ↔ Violated check_40da93d32d88_7 e :=
  conflict_iff _ _
example : tests check_40da93d32d88_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第十四条（节选）　商品房经营者不得使用虚假或者不规范的价格标志误导购房者，不得利用虚假或者使人误解的标价方式进行价格欺诈。
两项禁止
-/
def check_40da93d32d88_14 : Branch := ⟨.bb, "", "商品房经营者", "使用虚假或者不规范的价格标志误导购房者", "利用虚假或者使人误解的标价方式进行价格欺诈"⟩
theorem rule_40da93d32d88_14 (e) :
    evaluate check_40da93d32d88_14 e = .opposed ↔ Violated check_40da93d32d88_14 e :=
  conflict_iff _ _
example : tests check_40da93d32d88_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第十五条（节选）　出让市政公共资源使用权用于设置户外广告的，应当符合户外广告设置专项规划，并依法通过招标、拍卖等方式进行。
条件下的两项义务
-/
def check_7f7d1a29a307_15 : Branch := ⟨.dd, "出让市政公共资源使用权用于设置户外广告的", "", "符合户外广告设置专项规划", "依法通过招标、拍卖等方式进行"⟩
theorem rule_7f7d1a29a307_15 (e) :
    evaluate check_7f7d1a29a307_15 e = .opposed ↔ Violated check_7f7d1a29a307_15 e :=
  conflict_iff _ _
example : tests check_7f7d1a29a307_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第三十一条（节选）　气象灾害发生地的单位和个人应当如实提供气象灾害有关情况，不得隐瞒、谎报、虚报气象灾害情况。
义务与禁止
-/
def check_5f9258328499_31 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "如实提供气象灾害有关情况", "隐瞒、谎报、虚报气象灾害情况"⟩
theorem rule_5f9258328499_31 (e) :
    evaluate check_5f9258328499_31 e = .opposed ↔ Violated check_5f9258328499_31 e :=
  conflict_iff _ _
example : tests check_5f9258328499_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十三条（节选）　确有必要关闭、闲置或者拆除的，应当经所在地市、县（市）区环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取措施防止环境污染。
条件下的两项义务
-/
def check_56f412c2b1ac_13 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经所在地市、县（市）区环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取措施防止环境污染"⟩
theorem rule_56f412c2b1ac_13 (e) :
    evaluate check_56f412c2b1ac_13 e = .opposed ↔ Violated check_56f412c2b1ac_13 e :=
  conflict_iff _ _
example : tests check_56f412c2b1ac_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第二十六条（节选）　属于危险废物的，应当按照危险废物管理；
分句条件义务
-/
def check_56f412c2b1ac_26 : Branch := ⟨.d, "属于危险废物的", "", "按照危险废物管理", ""⟩
theorem rule_56f412c2b1ac_26 (e) :
    evaluate check_56f412c2b1ac_26 e = .opposed ↔ Violated check_56f412c2b1ac_26 e :=
  conflict_iff _ _
example : tests check_56f412c2b1ac_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第十七条（节选）　在历史遗留矿山生态修复过程中，不得以采代修，擅自开采矿产资源。
分句条件禁止
-/
def check_727bdd820ceb_17 : Branch := ⟨.b, "在历史遗留矿山生态修复过程中", "", "以采代修，擅自开采矿产资源", ""⟩
theorem rule_727bdd820ceb_17 (e) :
    evaluate check_727bdd820ceb_17 e = .opposed ↔ Violated check_727bdd820ceb_17 e :=
  conflict_iff _ _
example : tests check_727bdd820ceb_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第十八条（节选）　采矿权人决定停办、关闭矿山的，应当在矿山停办、关闭前完成矿山生态修复，并向矿山所在地县人民政府自然资源主管部门申请验收。
条件下的两项义务
-/
def check_727bdd820ceb_18 : Branch := ⟨.dd, "采矿权人决定停办、关闭矿山的", "", "在矿山停办、关闭前完成矿山生态修复", "向矿山所在地县人民政府自然资源主管部门申请验收"⟩
theorem rule_727bdd820ceb_18 (e) :
    evaluate check_727bdd820ceb_18 e = .opposed ↔ Violated check_727bdd820ceb_18 e :=
  conflict_iff _ _
example : tests check_727bdd820ceb_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十条（节选）　确因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_a432044acb04_10 : Branch := ⟨.dd, "确因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_a432044acb04_10 (e) :
    evaluate check_a432044acb04_10 e = .opposed ↔ Violated check_a432044acb04_10 e :=
  conflict_iff _ _
example : tests check_a432044acb04_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第三十五条（节选）　修复完成后，有关部门和单位应当按照程序及时停止披露，终止实施惩戒措施。
分句条件义务
-/
def check_a432044acb04_35 : Branch := ⟨.d, "修复完成后", "有关部门和单位", "按照程序及时停止披露，终止实施惩戒措施", ""⟩
theorem rule_a432044acb04_35 (e) :
    evaluate check_a432044acb04_35 e = .opposed ↔ Violated check_a432044acb04_35 e :=
  conflict_iff _ _
example : tests check_a432044acb04_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
