import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第三条（节选）　信安湖的保护，应当遵循科学规划、统一管理、保护优先、合理利用的原则。
并列原则核对
-/
def check_13b9d075f0b8_3 : Rule := ⟨.principles, "信安湖的保护，", "遵循", "科学规划", ["统一管理", "保护优先", "合理利用"]⟩
theorem rule_13b9d075f0b8_3 (e : Evidence) :
    review check_13b9d075f0b8_3 e = .unmet ↔ gap check_13b9d075f0b8_3 e :=
  gap_iff check_13b9d075f0b8_3 e
example : tests check_13b9d075f0b8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第二十四条（节选）　在信安湖内从事水上旅游、文化、体育等经营活动的，应当符合信安湖保护规划并达到安全、环保等方面的要求，
规定要求核对
-/
def check_13b9d075f0b8_24 : Rule := ⟨.provisions, "在信安湖内从事水上旅游、文化、体育等经营活动的，", "符合", "信安湖保护规划并达到安全、环保等方面的要求", []⟩
theorem rule_13b9d075f0b8_24 (e : Evidence) :
    review check_13b9d075f0b8_24 e = .unmet ↔ gap check_13b9d075f0b8_24 e :=
  gap_iff check_13b9d075f0b8_24 e
example : tests check_13b9d075f0b8_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第十八条（节选）　养犬人应当遵守养犬法律法规，
规定要求核对
-/
def check_19c6fb9332c4_18 : Rule := ⟨.provisions, "养犬人", "遵守", "养犬法律法规", []⟩
theorem rule_19c6fb9332c4_18 (e : Evidence) :
    review check_19c6fb9332c4_18 e = .unmet ↔ gap check_19c6fb9332c4_18 e :=
  gap_iff check_19c6fb9332c4_18 e
example : tests check_19c6fb9332c4_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第四条（节选）　历史文化街区保护，应当遵循科学规划、保护优先、合理利用、发展传承的原则，
并列原则核对
-/
def check_4b0f51f78fb4_4 : Rule := ⟨.principles, "历史文化街区保护，", "遵循", "科学规划", ["保护优先", "合理利用", "发展传承"]⟩
theorem rule_4b0f51f78fb4_4 (e : Evidence) :
    review check_4b0f51f78fb4_4 e = .unmet ↔ gap check_4b0f51f78fb4_4 e :=
  gap_iff check_4b0f51f78fb4_4 e
example : tests check_4b0f51f78fb4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第二十六条（节选）　在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物及其他设施，应当符合历史文化街区保护规划，
规划方案核对
-/
def check_4b0f51f78fb4_26 : Rule := ⟨.planning, "在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物及其他设施，", "符合", "历史文化街区保护规划", []⟩
theorem rule_4b0f51f78fb4_26 (e : Evidence) :
    review check_4b0f51f78fb4_26 e = .unmet ↔ gap check_4b0f51f78fb4_26 e :=
  gap_iff check_4b0f51f78fb4_26 e
example : tests check_4b0f51f78fb4_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第七条（节选）　城市绿化养护管理应当符合城市绿化行政主管部门制定的城市绿地养护技术规范，
标准规范核对
-/
def check_18d95c5a4659_7 : Rule := ⟨.technical, "城市绿化养护管理", "符合", "城市绿化行政主管部门制定的城市绿地养护技术规范", []⟩
theorem rule_18d95c5a4659_7 (e : Evidence) :
    review check_18d95c5a4659_7 e = .unmet ↔ gap check_18d95c5a4659_7 e :=
  gap_iff check_18d95c5a4659_7 e
example : tests check_18d95c5a4659_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第十条（节选）　建设工程项目绿线控制宽度和绿地率指标应当遵守国家、省有关技术规定。
规定要求核对
-/
def check_18d95c5a4659_10 : Rule := ⟨.provisions, "建设工程项目绿线控制宽度和绿地率指标", "遵守", "国家、省有关技术规定", []⟩
theorem rule_18d95c5a4659_10 (e : Evidence) :
    review check_18d95c5a4659_10 e = .unmet ↔ gap check_18d95c5a4659_10 e :=
  gap_iff check_18d95c5a4659_10 e
example : tests check_18d95c5a4659_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第十五条（节选）　旅游活动应当遵守景区管理制度，
规定要求核对
-/
def check_96feec3a0e45_15 : Rule := ⟨.provisions, "旅游活动", "遵守", "景区管理制度", []⟩
theorem rule_96feec3a0e45_15 (e : Evidence) :
    review check_96feec3a0e45_15 e = .unmet ↔ gap check_96feec3a0e45_15 e :=
  gap_iff check_96feec3a0e45_15 e
example : tests check_96feec3a0e45_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第三条（节选）　业主和物业服务人开展物业管理活动，应当遵循诚信友善、公平公开、有偿服务的原则。
并列原则核对
-/
def check_40bd46e35bce_3 : Rule := ⟨.principles, "业主和物业服务人开展物业管理活动，", "遵循", "诚信友善", ["公平公开", "有偿服务"]⟩
theorem rule_40bd46e35bce_3 (e : Evidence) :
    review check_40bd46e35bce_3 e = .unmet ↔ gap check_40bd46e35bce_3 e :=
  gap_iff check_40bd46e35bce_3 e
example : tests check_40bd46e35bce_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第九条（节选）　第三方机构应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_40bd46e35bce_9 : Rule := ⟨.principles, "第三方机构", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_40bd46e35bce_9 (e : Evidence) :
    review check_40bd46e35bce_9 e = .unmet ↔ gap check_40bd46e35bce_9 e :=
  gap_iff check_40bd46e35bce_9 e
example : tests check_40bd46e35bce_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第九条（节选）　电梯机房、井道、底坑等工程设计，应当满足电梯安全运行所需的建筑结构、消防要求和应急救援条件等方面的技术规范要求。
规定要求核对
-/
def check_3bfcc3faa787_9 : Rule := ⟨.provisions, "电梯机房、井道、底坑等工程设计，", "满足", "电梯安全运行所需的建筑结构、消防要求和应急救援条件等方面的技术规范要求", []⟩
theorem rule_3bfcc3faa787_9 (e : Evidence) :
    review check_3bfcc3faa787_9 e = .unmet ↔ gap check_3bfcc3faa787_9 e :=
  gap_iff check_3bfcc3faa787_9 e
example : tests check_3bfcc3faa787_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第六条（节选）　碳账户数据的核算应当执行国家标准；
标准规范核对
-/
def check_4d16a80d1738_6 : Rule := ⟨.technical, "碳账户数据的核算", "执行", "国家标准", []⟩
theorem rule_4d16a80d1738_6 (e : Evidence) :
    review check_4d16a80d1738_6 e = .unmet ↔ gap check_4d16a80d1738_6 e :=
  gap_iff check_4d16a80d1738_6 e
example : tests check_4d16a80d1738_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第七条（节选）　碳账户建设和应用应当遵守网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求，
规定要求核对
-/
def check_4d16a80d1738_7 : Rule := ⟨.provisions, "碳账户建设和应用", "遵守", "网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求", []⟩
theorem rule_4d16a80d1738_7 (e : Evidence) :
    review check_4d16a80d1738_7 e = .unmet ↔ gap check_4d16a80d1738_7 e :=
  gap_iff check_4d16a80d1738_7 e
example : tests check_4d16a80d1738_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第三条（节选）　校企合作应当坚持育人为本、平等自愿、互惠共赢的原则，
并列原则核对
-/
def check_0bf9c85e0836_3 : Rule := ⟨.principles, "校企合作", "坚持", "育人为本", ["平等自愿", "互惠共赢"]⟩
theorem rule_0bf9c85e0836_3 (e : Evidence) :
    review check_0bf9c85e0836_3 e = .unmet ↔ gap check_0bf9c85e0836_3 e :=
  gap_iff check_0bf9c85e0836_3 e
example : tests check_0bf9c85e0836_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
