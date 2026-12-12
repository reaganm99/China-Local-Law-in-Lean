import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第四条（节选）　保护区的建设和管理应当坚持全面规划、严格保护、科学管理、合理利用、持续发展的原则，
并列原则核对
-/
def check_f3c4a32e9515_4 : Rule := ⟨.principles, "保护区的建设和管理", "坚持", "全面规划", ["严格保护", "科学管理", "合理利用", "持续发展"]⟩
theorem rule_f3c4a32e9515_4 (e : Evidence) :
    review check_f3c4a32e9515_4 e = .unmet ↔ gap check_f3c4a32e9515_4 e :=
  gap_iff check_f3c4a32e9515_4 e
example : tests check_f3c4a32e9515_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第十三条（节选）　城市中的建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所（地）、城市水域、居住区等的容貌建设与管理应当符合国家和自治区规定的城市容貌标准。
标准规范核对
-/
def check_9b3e344dd748_13 : Rule := ⟨.technical, "城市中的建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所（地）、城市水域、居住区等的容貌建设与管理", "符合", "国家和自治区规定的城市容貌标准", []⟩
theorem rule_9b3e344dd748_13 (e : Evidence) :
    review check_9b3e344dd748_13 e = .unmet ↔ gap check_9b3e344dd748_13 e :=
  gap_iff check_9b3e344dd748_13 e
example : tests check_9b3e344dd748_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第十九条（节选）　在道路、广场、绿地、建（构）筑物墙体、机动车（船）外厢体等处设置牌匾、标牌、条幅、橱窗、画廊、商业门面、实物造型、空中飘浮物、充气模型等设施的，应当符合城市容貌标准，
标准规范核对
-/
def check_9b3e344dd748_19 : Rule := ⟨.technical, "在道路、广场、绿地、建（构）筑物墙体、机动车（船）外厢体等处设置牌匾、标牌、条幅、橱窗、画廊、商业门面、实物造型、空中飘浮物、充气模型等设施的，", "符合", "城市容貌标准", []⟩
theorem rule_9b3e344dd748_19 (e : Evidence) :
    review check_9b3e344dd748_19 e = .unmet ↔ gap check_9b3e344dd748_19 e :=
  gap_iff check_9b3e344dd748_19 e
example : tests check_9b3e344dd748_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第十条（节选）　电梯机房、井道、底坑、通道等土建工程及电梯供电的设计和施工，应当符合法律、法规和电梯安全技术规范以及其他相关设计规范。
标准规范核对
-/
def check_cfd7fc1dd184_10 : Rule := ⟨.technical, "电梯机房、井道、底坑、通道等土建工程及电梯供电的设计和施工，", "符合", "法律、法规和电梯安全技术规范以及其他相关设计规范", []⟩
theorem rule_cfd7fc1dd184_10 (e : Evidence) :
    review check_cfd7fc1dd184_10 e = .unmet ↔ gap check_cfd7fc1dd184_10 e :=
  gap_iff check_cfd7fc1dd184_10 e
example : tests check_cfd7fc1dd184_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第二十条（节选）　更新后应当满足经济适用、安全耐久、运行平稳、绿色环保和通信畅通等要求。
规定要求核对
-/
def check_cfd7fc1dd184_20 : Rule := ⟨.provisions, "更新后", "满足", "经济适用、安全耐久、运行平稳、绿色环保和通信畅通等要求", []⟩
theorem rule_cfd7fc1dd184_20 (e : Evidence) :
    review check_cfd7fc1dd184_20 e = .unmet ↔ gap check_cfd7fc1dd184_20 e :=
  gap_iff check_cfd7fc1dd184_20 e
example : tests check_cfd7fc1dd184_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第五条（节选）　绿色矿山建设应当执行国家、自治区相关标准。
标准规范核对
-/
def check_9440267c77ff_5 : Rule := ⟨.technical, "绿色矿山建设", "执行", "国家、自治区相关标准", []⟩
theorem rule_9440267c77ff_5 (e : Evidence) :
    review check_9440267c77ff_5 e = .unmet ↔ gap check_9440267c77ff_5 e :=
  gap_iff check_9440267c77ff_5 e
example : tests check_9440267c77ff_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第七条（节选）　非物质文化遗产代表性传承人的申报认定，应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_091e3df74af0_7 : Rule := ⟨.principles, "非物质文化遗产代表性传承人的申报认定，", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_091e3df74af0_7 (e : Evidence) :
    review check_091e3df74af0_7 e = .unmet ↔ gap check_091e3df74af0_7 e :=
  gap_iff check_091e3df74af0_7 e
example : tests check_091e3df74af0_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
