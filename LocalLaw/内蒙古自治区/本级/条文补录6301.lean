import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三十六条（节选）　研究开发机构、高等院校等事业单位正职领导是科技成果的主要完成人或者对科技成果转化作出重要贡献的，可以按照规定获得现金奖励，
可选办理依据核对
-/
def check_f430d07044b0_36 : Rule :=
  ⟨"研究开发机构、高等院校等事业单位正职领导是科技成果的主要完成人或者对科技成果转化作出重要贡献的，可以", true, "按照规定", "获得现金奖励", .rules, false⟩
theorem rule_f430d07044b0_36 (e : Evidence) :
    review check_f430d07044b0_36 e = .met ↔ observed check_f430d07044b0_36 e :=
  met_iff check_f430d07044b0_36 e
example : tests check_f430d07044b0_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十八条（节选）　职业社会体育指导员应当按照有关规定取得执业资格。
明示办理依据核对
-/
def check_1ed447b22618_38 : Rule :=
  ⟨"职业社会体育指导员应当", false, "按照有关规定", "取得执业资格", .rules, false⟩
theorem rule_1ed447b22618_38 (e : Evidence) :
    review check_1ed447b22618_38 e = .met ↔ observed check_1ed447b22618_38 e :=
  met_iff check_1ed447b22618_38 e
example : tests check_1ed447b22618_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第四十五条（节选）　旗县级以上人民政府交通运输主管部门接到工程质量事故报告后，应当按照有关规定上报事故情况，
明示办理依据核对
-/
def check_a1c634755d37_45 : Rule :=
  ⟨"旗县级以上人民政府交通运输主管部门接到工程质量事故报告后，应当", false, "按照有关规定", "上报事故情况", .rules, false⟩
theorem rule_a1c634755d37_45 (e : Evidence) :
    review check_a1c634755d37_45 e = .met ↔ observed check_a1c634755d37_45 e :=
  met_iff check_a1c634755d37_45 e
example : tests check_a1c634755d37_45 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十七条（节选）　农村牧区公路应当按照规定命名和编号。
明示办理依据核对
-/
def check_96b796410faf_27 : Rule :=
  ⟨"农村牧区公路应当", false, "按照规定", "命名和编号", .rules, false⟩
theorem rule_96b796410faf_27 (e : Evidence) :
    review check_96b796410faf_27 e = .met ↔ observed check_96b796410faf_27 e :=
  met_iff check_96b796410faf_27 e
example : tests check_96b796410faf_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第十四条（节选）　取用水单位和个人需要变更取水许可事项的，必须按照有关规定重新办理取水许可申请，
明示办理依据核对
-/
def check_f3810f119ebd_14 : Rule :=
  ⟨"取用水单位和个人需要变更取水许可事项的，必须", false, "按照有关规定", "重新办理取水许可申请", .rules, false⟩
theorem rule_f3810f119ebd_14 (e : Evidence) :
    review check_f3810f119ebd_14 e = .met ↔ observed check_f3810f119ebd_14 e :=
  met_iff check_f3810f119ebd_14 e
example : tests check_f3810f119ebd_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十六条（节选）　公共文化、体育、休闲等公益性场所应当按照有关规定，对未成年人免费或者优惠开放。
明示办理依据核对
-/
def check_061993441a02_36 : Rule :=
  ⟨"公共文化、体育、休闲等公益性场所应当", false, "按照有关规定", "对未成年人免费或者优惠开放", .rules, false⟩
theorem rule_061993441a02_36 (e : Evidence) :
    review check_061993441a02_36 e = .met ↔ observed check_061993441a02_36 e :=
  met_iff check_061993441a02_36 e
example : tests check_061993441a02_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第十七条（节选）　卫生健康、农牧、林业和草原等部门应当按照各自职责加大公共卫生安全、疫病防治、野生动物保护等方面法律法规和相关知识的宣传力度，
明示办理依据核对
-/
def check_b811b8fb2bad_17 : Rule :=
  ⟨"卫生健康、农牧、林业和草原等部门应当", false, "按照各自职责", "加大公共卫生安全、疫病防治、野生动物保护等方面法律法规和相关知识的宣传力度", .division, false⟩
theorem rule_b811b8fb2bad_17 (e : Evidence) :
    review check_b811b8fb2bad_17 e = .met ↔ observed check_b811b8fb2bad_17 e :=
  met_iff check_b811b8fb2bad_17 e
example : tests check_b811b8fb2bad_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十八条（节选）　移动式压力容器、气瓶充装单位发现超过安全检验合格有效期未经检验的移动式压力容器、气瓶，应当按照规定送特种设备检验检测机构检验。
明示办理依据核对
-/
def check_9e1afc177b30_18 : Rule :=
  ⟨"移动式压力容器、气瓶充装单位发现超过安全检验合格有效期未经检验的移动式压力容器、气瓶，应当", false, "按照规定", "送特种设备检验检测机构检验", .rules, false⟩
theorem rule_9e1afc177b30_18 (e : Evidence) :
    review check_9e1afc177b30_18 e = .met ↔ observed check_9e1afc177b30_18 e :=
  met_iff check_9e1afc177b30_18 e
example : tests check_9e1afc177b30_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第三十二条（节选）　生产经营转基因食品应当按照规定显著标示。
明示办理依据核对
-/
def check_0c1b0e5c5225_32 : Rule :=
  ⟨"生产经营转基因食品应当", false, "按照规定", "显著标示", .rules, false⟩
theorem rule_0c1b0e5c5225_32 (e : Evidence) :
    review check_0c1b0e5c5225_32 e = .met ↔ observed check_0c1b0e5c5225_32 e :=
  met_iff check_0c1b0e5c5225_32 e
example : tests check_0c1b0e5c5225_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
