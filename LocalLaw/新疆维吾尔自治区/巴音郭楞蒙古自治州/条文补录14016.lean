import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十六条（节选）　鼓励和支持经营主体依法开展下列活动：（一）加强与科研单位、高等院校、文博机构、文艺团体等合作，研发推广木雕、骨雕、玉石、芦苇等文化旅游创意产品，建设文化旅游产品电商平台、直播基地，设立文化旅游商品专区专柜，全力打造“巴州好礼”品牌；（二）推广创新博斯腾湖湖鲜、罗布人烧烤、江格尔盛宴等地方特色美食产品，建设特色美食品牌店和休闲街区等；（三）传承和发扬老字号品牌，将老字号技艺展示、文化故事融入旅游线路，在历史文化街区、景区开设体验店、工坊，开发文化旅游主题产品；（四）结合“互联网+新技术”，建设度假型、会议型、营地型、旅居型等具有本地文化和资源特色的高品质酒店，发展快捷连锁酒店、乡村民宿、青年旅社、自驾营地等大众旅游住宿设施；（五）其他有利于促进文化旅游发展的活动。
列举事项的分项归属
-/
def check_8d5572ddccb9_26 : Rule :=
  ⟨"鼓励和支持经营主体依法开展下列活动：", .candidate, ["加强与科研单位、高等院校、文博机构、文艺团体等合作，研发推广木雕、骨雕、玉石、芦苇等文化旅游创意产品，建设文化旅游产品电商平台、直播基地，设立文化旅游商品专区专柜，全力打造“巴州好礼”品牌", "推广创新博斯腾湖湖鲜、罗布人烧烤、江格尔盛宴等地方特色美食产品，建设特色美食品牌店和休闲街区等", "传承和发扬老字号品牌，将老字号技艺展示、文化故事融入旅游线路，在历史文化街区、景区开设体验店、工坊，开发文化旅游主题产品", "结合“互联网+新技术”，建设度假型、会议型、营地型、旅居型等具有本地文化和资源特色的高品质酒店，发展快捷连锁酒店、乡村民宿、青年旅社、自驾营地等大众旅游住宿设施", "其他有利于促进文化旅游发展的活动"]⟩
theorem rule_8d5572ddccb9_26 (e : Evidence) :
    confirmed check_8d5572ddccb9_26 e = true ↔ e.sameCase = true ∧ e.common check_8d5572ddccb9_26.head = .yes ∧
      (∃ s ∈ check_8d5572ddccb9_26.items, matched check_8d5572ddccb9_26 e s = true) ∧
      (requiresAll check_8d5572ddccb9_26.mode = true → ∀ s ∈ check_8d5572ddccb9_26.items, accounted check_8d5572ddccb9_26 e s = true) :=
  confirmed_iff check_8d5572ddccb9_26 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十八条（节选）　管道燃气经营者应当遵守下列规定：（一）设立并公布二十四小时用户服务电话，并为用户缴纳、查询燃气收费和其他服务提供便利；（二）公布管道燃气报装、改装条件，不得拒绝燃气管网覆盖范围内符合用气条件的单位和个人的报装、改装申请，不得拒绝向验收合格的管道燃气设施供气；（三）首次通气和每个采暖期前应当入户检查，城镇居民燃气用户、单位燃气用户每年不少于一次，农村居民燃气用户每年不少于两次，工作人员应当佩带统一标识并出示有效工作证件。
逐项要求的履行记录
-/
def check_c0fb7ef6d5ce_18 : Rule :=
  ⟨"管道燃气经营者应当遵守下列规定：", .duty, ["设立并公布二十四小时用户服务电话，并为用户缴纳、查询燃气收费和其他服务提供便利", "公布管道燃气报装、改装条件，不得拒绝燃气管网覆盖范围内符合用气条件的单位和个人的报装、改装申请，不得拒绝向验收合格的管道燃气设施供气", "首次通气和每个采暖期前应当入户检查，城镇居民燃气用户、单位燃气用户每年不少于一次，农村居民燃气用户每年不少于两次，工作人员应当佩带统一标识并出示有效工作证件"]⟩
theorem rule_c0fb7ef6d5ce_18 (e : Evidence) :
    confirmed check_c0fb7ef6d5ce_18 e = true ↔ e.sameCase = true ∧ e.common check_c0fb7ef6d5ce_18.head = .yes ∧
      (∃ s ∈ check_c0fb7ef6d5ce_18.items, matched check_c0fb7ef6d5ce_18 e s = true) ∧
      (requiresAll check_c0fb7ef6d5ce_18.mode = true → ∀ s ∈ check_c0fb7ef6d5ce_18.items, accounted check_c0fb7ef6d5ce_18 e s = true) :=
  confirmed_iff check_c0fb7ef6d5ce_18 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第十一条（节选）　业主自行管理的，应当对下列事项作出决定，向县市人民政府房地产行政主管部门备案，并抄送街道办事处或者乡镇人民政府：（一）自行管理的执行机构、管理人；（二）自行管理的内容、标准、费用和期限；（三）聘请专业机构的方案；（四）其他有关自行管理的内容。
列举事项的分项归属
-/
def check_7544b42e8e33_11 : Rule :=
  ⟨"业主自行管理的，应当对下列事项作出决定，向县市人民政府房地产行政主管部门备案，并抄送街道办事处或者乡镇人民政府：", .candidate, ["自行管理的执行机构、管理人", "自行管理的内容、标准、费用和期限", "聘请专业机构的方案", "其他有关自行管理的内容"]⟩
theorem rule_7544b42e8e33_11 (e : Evidence) :
    confirmed check_7544b42e8e33_11 e = true ↔ e.sameCase = true ∧ e.common check_7544b42e8e33_11.head = .yes ∧
      (∃ s ∈ check_7544b42e8e33_11.items, matched check_7544b42e8e33_11 e s = true) ∧
      (requiresAll check_7544b42e8e33_11.mode = true → ∀ s ∈ check_7544b42e8e33_11.items, accounted check_7544b42e8e33_11 e s = true) :=
  confirmed_iff check_7544b42e8e33_11 e
set_option maxRecDepth 4096 in
example : tests check_7544b42e8e33_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十三条（节选）　单位因工作需要饲养犬只的，应当符合下列条件：（一）具有合法的主体资格；（二）具有犬笼、犬舍或者围墙等圈养设施；（三）具有专门犬只管养人员；（四）具有养犬安全管理制度。
逐项要求的履行记录
-/
def check_abde26052107_13 : Rule :=
  ⟨"单位因工作需要饲养犬只的，应当符合下列条件：", .duty, ["具有合法的主体资格", "具有犬笼、犬舍或者围墙等圈养设施", "具有专门犬只管养人员", "具有养犬安全管理制度"]⟩
theorem rule_abde26052107_13 (e : Evidence) :
    confirmed check_abde26052107_13 e = true ↔ e.sameCase = true ∧ e.common check_abde26052107_13.head = .yes ∧
      (∃ s ∈ check_abde26052107_13.items, matched check_abde26052107_13 e s = true) ∧
      (requiresAll check_abde26052107_13.mode = true → ∀ s ∈ check_abde26052107_13.items, accounted check_abde26052107_13 e s = true) :=
  confirmed_iff check_abde26052107_13 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十五条（节选）　有下列情形之一的，养犬人应当持养犬登记证及相关材料到登记机关办理变更、注销登记：（一）养犬人的居住地或者单位住所地变更的，应当自变更之日起十五日内持养犬登记证办理变更登记；（二）饲养的犬只出售或者赠与他人的，购买人或者受赠人应当自购买或者受赠之日起十五日内办理变更登记；（三）饲养的犬只失踪、死亡的，应当自失踪、死亡之日起十五日内办理注销登记；（四）放弃饲养犬只的，应当将犬只送交犬只收容场所，自送交犬只收容场所之日起十五日内办理注销登记。
择一事由的触发
-/
def check_abde26052107_15 : Rule :=
  ⟨"有下列情形之一的，养犬人应当持养犬登记证及相关材料到登记机关办理变更、注销登记：", .reason, ["养犬人的居住地或者单位住所地变更的，应当自变更之日起十五日内持养犬登记证办理变更登记", "饲养的犬只出售或者赠与他人的，购买人或者受赠人应当自购买或者受赠之日起十五日内办理变更登记", "饲养的犬只失踪、死亡的，应当自失踪、死亡之日起十五日内办理注销登记", "放弃饲养犬只的，应当将犬只送交犬只收容场所，自送交犬只收容场所之日起十五日内办理注销登记"]⟩
theorem rule_abde26052107_15 (e : Evidence) :
    confirmed check_abde26052107_15 e = true ↔ e.sameCase = true ∧ e.common check_abde26052107_15.head = .yes ∧
      (∃ s ∈ check_abde26052107_15.items, matched check_abde26052107_15 e s = true) ∧
      (requiresAll check_abde26052107_15.mode = true → ∀ s ∈ check_abde26052107_15.items, accounted check_abde26052107_15 e s = true) :=
  confirmed_iff check_abde26052107_15 e
set_option maxRecDepth 4096 in
example : tests check_abde26052107_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
