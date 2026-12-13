import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第三条（节选）　延安革命遗址保护工作应当坚持"保护为主、抢救第一"的方针，贯彻"有效保护、合理利用、加强管理"的原则，正确处理延安革命遗址保护与城市建设的关系。
地方制度涉及的职责范围与受益对象
-/
-- 核对保护工作所适用的方针。第一项取「延安革命遗址保护工作」这类主体或条件，第二项取「保护为主」这类对应事项。
def listedPair_da67c7d32c61_3 (scope item : String) : Bool :=
  (["延安革命遗址保护工作"] : List String).contains scope && (["保护为主", "抢救第一"] : List String).contains item
theorem rule_da67c7d32c61_3 (s i : String) :
    listedPair_da67c7d32c61_3 s i = true ↔ s ∈ (["延安革命遗址保护工作"] : List String) ∧ i ∈ (["保护为主", "抢救第一"] : List String) := by
  simp only [listedPair_da67c7d32c61_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_da67c7d32c61_3 "延安革命遗址保护工作" "保护为主" = true := by decide
example : listedPair_da67c7d32c61_3 "延安革命遗址保护工作" "抢救第一" = true := by decide
example : listedPair_da67c7d32c61_3 "延安革命遗址保护工作" "未列事项" = false := by decide
example : listedPair_da67c7d32c61_3 "未列对象" "抢救第一" = false := by decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十九条（节选）　常务委员会会议运用现代信息技术，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
地方制度涉及的职责范围与受益对象
-/
-- 限为履职提供便利的会议方式。第一项取「常务委员会组成人员」这类主体或条件，第二项取「网络视频」这类对应事项。
def listedPair_52d9ef2a5f71_19 (scope item : String) : Bool :=
  (["常务委员会组成人员", "列席人员"] : List String).contains scope && (["网络视频"] : List String).contains item
theorem rule_52d9ef2a5f71_19 (s i : String) :
    listedPair_52d9ef2a5f71_19 s i = true ↔ s ∈ (["常务委员会组成人员", "列席人员"] : List String) ∧ i ∈ (["网络视频"] : List String) := by
  simp only [listedPair_52d9ef2a5f71_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_52d9ef2a5f71_19 "常务委员会组成人员" "网络视频" = true := by decide
example : listedPair_52d9ef2a5f71_19 "列席人员" "网络视频" = true := by decide
example : listedPair_52d9ef2a5f71_19 "常务委员会组成人员" "未列事项" = false := by decide
example : listedPair_52d9ef2a5f71_19 "未列对象" "网络视频" = false := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四十四条（节选）　除本章规定外，区域性行业性工资集体协商其他程序，依照本条例其他条款执行。
地方制度涉及的职责范围与受益对象
-/
-- 限本章规定外的工资集体协商其他程序的适用依据。第一项取「区域性」这类主体或条件，第二项取「本条例其他条款」这类对应事项。
def listedPair_99a20e2e8c05_44 (scope item : String) : Bool :=
  (["区域性", "行业性"] : List String).contains scope && (["本条例其他条款"] : List String).contains item
theorem rule_99a20e2e8c05_44 (s i : String) :
    listedPair_99a20e2e8c05_44 s i = true ↔ s ∈ (["区域性", "行业性"] : List String) ∧ i ∈ (["本条例其他条款"] : List String) := by
  simp only [listedPair_99a20e2e8c05_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99a20e2e8c05_44 "区域性" "本条例其他条款" = true := by decide
example : listedPair_99a20e2e8c05_44 "行业性" "本条例其他条款" = true := by decide
example : listedPair_99a20e2e8c05_44 "区域性" "未列事项" = false := by decide
example : listedPair_99a20e2e8c05_44 "未列对象" "本条例其他条款" = false := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十二条（节选）　企业缴纳的基本养老保险费在税前列支；
地方制度涉及的职责范围与受益对象
-/
-- 仅核企业基本养老保险费用的列支阶段。第一项取「企业缴纳的基本养老保险费」这类主体或条件，第二项取「税前列支」这类对应事项。
def listedPair_2445d4f8a228_12 (scope item : String) : Bool :=
  (["企业缴纳的基本养老保险费"] : List String).contains scope && (["税前列支"] : List String).contains item
theorem rule_2445d4f8a228_12 (s i : String) :
    listedPair_2445d4f8a228_12 s i = true ↔ s ∈ (["企业缴纳的基本养老保险费"] : List String) ∧ i ∈ (["税前列支"] : List String) := by
  simp only [listedPair_2445d4f8a228_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2445d4f8a228_12 "企业缴纳的基本养老保险费" "税前列支" = true := by decide
example : listedPair_2445d4f8a228_12 "企业缴纳的基本养老保险费" "税前列支" = true := by decide
example : listedPair_2445d4f8a228_12 "企业缴纳的基本养老保险费" "未列事项" = false := by decide
example : listedPair_2445d4f8a228_12 "未列对象" "税前列支" = false := by decide

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第四十二条（节选）　职业教育经费通过财政拨款、举办者自筹、受教育者缴费、社会捐助等多种渠道筹集。
地方制度涉及的职责范围与受益对象
-/
-- 核对明示筹集渠道。第一项取「职业教育经费」这类主体或条件，第二项取「财政拨款」这类对应事项。
def listedPair_732fcf0854bd_42 (scope item : String) : Bool :=
  (["职业教育经费"] : List String).contains scope && (["财政拨款", "举办者自筹", "受教育者缴费", "社会捐助"] : List String).contains item
theorem rule_732fcf0854bd_42 (s i : String) :
    listedPair_732fcf0854bd_42 s i = true ↔ s ∈ (["职业教育经费"] : List String) ∧ i ∈ (["财政拨款", "举办者自筹", "受教育者缴费", "社会捐助"] : List String) := by
  simp only [listedPair_732fcf0854bd_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_732fcf0854bd_42 "职业教育经费" "财政拨款" = true := by decide
example : listedPair_732fcf0854bd_42 "职业教育经费" "社会捐助" = true := by decide
example : listedPair_732fcf0854bd_42 "职业教育经费" "未列事项" = false := by decide
example : listedPair_732fcf0854bd_42 "未列对象" "社会捐助" = false := by decide

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十八条（节选）　禁止伪造、变造、买卖、转让、租借特许猎捕证、狩猎证、人工繁育许可证及专用标识，出售、购买、利用本办法规定保护的野生动物及其制品的批准文件，或者允许进出口证明书、进出口等批准文件。
地方制度涉及的职责范围与受益对象
-/
-- 限第一组证件标识相关禁令。第一项取「伪造」这类主体或条件，第二项取「特许猎捕证」这类对应事项。
def listedPair_0c9f6a7a60d7_28 (scope item : String) : Bool :=
  (["伪造", "变造", "买卖", "转让", "租借"] : List String).contains scope && (["特许猎捕证", "狩猎证", "人工繁育许可证", "专用标识"] : List String).contains item
theorem rule_0c9f6a7a60d7_28 (s i : String) :
    listedPair_0c9f6a7a60d7_28 s i = true ↔ s ∈ (["伪造", "变造", "买卖", "转让", "租借"] : List String) ∧ i ∈ (["特许猎捕证", "狩猎证", "人工繁育许可证", "专用标识"] : List String) := by
  simp only [listedPair_0c9f6a7a60d7_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0c9f6a7a60d7_28 "伪造" "特许猎捕证" = true := by decide
example : listedPair_0c9f6a7a60d7_28 "租借" "专用标识" = true := by decide
example : listedPair_0c9f6a7a60d7_28 "伪造" "未列事项" = false := by decide
example : listedPair_0c9f6a7a60d7_28 "未列对象" "专用标识" = false := by decide

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十条（节选）　省、设区的市、县（区、市）可以设立"见义勇为奖励专项资金"，用于奖励同违法犯罪行为作斗争的公民。
地方制度涉及的职责范围与受益对象
-/
-- 核对可以设立专项资金的行政层级。第一项取「省」这类主体或条件，第二项取「见义勇为奖励专项资金」这类对应事项。
def listedPair_ef23a25d815c_30 (scope item : String) : Bool :=
  (["省", "设区的市", "县（区", "市）"] : List String).contains scope && (["见义勇为奖励专项资金"] : List String).contains item
theorem rule_ef23a25d815c_30 (s i : String) :
    listedPair_ef23a25d815c_30 s i = true ↔ s ∈ (["省", "设区的市", "县（区", "市）"] : List String) ∧ i ∈ (["见义勇为奖励专项资金"] : List String) := by
  simp only [listedPair_ef23a25d815c_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ef23a25d815c_30 "省" "见义勇为奖励专项资金" = true := by decide
example : listedPair_ef23a25d815c_30 "市）" "见义勇为奖励专项资金" = true := by decide
example : listedPair_ef23a25d815c_30 "省" "未列事项" = false := by decide
example : listedPair_ef23a25d815c_30 "未列对象" "见义勇为奖励专项资金" = false := by decide

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第六条（节选）　科普工作的对象是全体公民，重点是青少年、农民和各级领导干部。
地方制度涉及的职责范围与受益对象
-/
-- 只核对重点对象，服务范围仍为全体公民。第一项取「科普工作」这类主体或条件，第二项取「青少年」这类对应事项。
def listedPair_e3264b2340ff_6 (scope item : String) : Bool :=
  (["科普工作"] : List String).contains scope && (["青少年", "农民", "各级领导干部"] : List String).contains item
theorem rule_e3264b2340ff_6 (s i : String) :
    listedPair_e3264b2340ff_6 s i = true ↔ s ∈ (["科普工作"] : List String) ∧ i ∈ (["青少年", "农民", "各级领导干部"] : List String) := by
  simp only [listedPair_e3264b2340ff_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3264b2340ff_6 "科普工作" "青少年" = true := by decide
example : listedPair_e3264b2340ff_6 "科普工作" "各级领导干部" = true := by decide
example : listedPair_e3264b2340ff_6 "科普工作" "未列事项" = false := by decide
example : listedPair_e3264b2340ff_6 "未列对象" "各级领导干部" = false := by decide

end LocalLaw.Supplement
