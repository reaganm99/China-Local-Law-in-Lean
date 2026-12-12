import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第三条（节选）　城市居住区配套设施的配置应当符合国土空间规划，
规划方案核对
-/
def check_dc5044daa8a9_3 : Rule := ⟨.planning, "城市居住区配套设施的配置", "符合", "国土空间规划", []⟩
theorem rule_dc5044daa8a9_3 (e : Evidence) :
    review check_dc5044daa8a9_3 e = .unmet ↔ gap check_dc5044daa8a9_3 e :=
  gap_iff check_dc5044daa8a9_3 e
example : tests check_dc5044daa8a9_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第六条（节选）　市、县（市、区）人民政府、建设单位应当执行国家关于城市居住区配套设施配置的强制性标准。
标准规范核对
-/
def check_dc5044daa8a9_6 : Rule := ⟨.technical, "市、县（市、区）人民政府、建设单位", "执行", "国家关于城市居住区配套设施配置的强制性标准", []⟩
theorem rule_dc5044daa8a9_6 (e : Evidence) :
    review check_dc5044daa8a9_6 e = .unmet ↔ gap check_dc5044daa8a9_6 e :=
  gap_iff check_dc5044daa8a9_6 e
example : tests check_dc5044daa8a9_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十五条（节选）　社区卫生服务配套设施的设置，应当遵守有关法律、法规和国家有关卫生工作的规定。
规定要求核对
-/
def check_dc5044daa8a9_15 : Rule := ⟨.provisions, "社区卫生服务配套设施的设置，", "遵守", "有关法律、法规和国家有关卫生工作的规定", []⟩
theorem rule_dc5044daa8a9_15 (e : Evidence) :
    review check_dc5044daa8a9_15 e = .unmet ↔ gap check_dc5044daa8a9_15 e :=
  gap_iff check_dc5044daa8a9_15 e
example : tests check_dc5044daa8a9_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十条（节选）　临街建筑物和构筑物应当符合城市容貌标准。
标准规范核对
-/
def check_61f000019b6e_10 : Rule := ⟨.technical, "临街建筑物和构筑物", "符合", "城市容貌标准", []⟩
theorem rule_61f000019b6e_10 (e : Evidence) :
    review check_61f000019b6e_10 e = .unmet ↔ gap check_61f000019b6e_10 e :=
  gap_iff check_61f000019b6e_10 e
example : tests check_61f000019b6e_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十三条（节选）　利用城市湖泊从事旅游、水上运动等开发活动的，应当符合城市湖泊保护规划要求，
规划方案核对
-/
def check_a29c84314523_13 : Rule := ⟨.planning, "利用城市湖泊从事旅游、水上运动等开发活动的，", "符合", "城市湖泊保护规划要求", []⟩
theorem rule_a29c84314523_13 (e : Evidence) :
    review check_a29c84314523_13 e = .unmet ↔ gap check_a29c84314523_13 e :=
  gap_iff check_a29c84314523_13 e
example : tests check_a29c84314523_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十四条（节选）　投放的共享车辆应当符合国家标准，
标准规范核对
-/
def check_b8255bb92e67_34 : Rule := ⟨.technical, "投放的共享车辆", "符合", "国家标准", []⟩
theorem rule_b8255bb92e67_34 (e : Evidence) :
    review check_b8255bb92e67_34 e = .unmet ↔ gap check_b8255bb92e67_34 e :=
  gap_iff check_b8255bb92e67_34 e
example : tests check_b8255bb92e67_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
