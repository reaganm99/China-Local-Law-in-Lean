import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第十二条（节选）　公园广场内设置水、电、燃气、通信等管线和其他市政设施，应当符合景观和相关安全规范要求，
规定要求核对
-/
def check_fdcc39418e9d_12 : Rule := ⟨.provisions, "公园广场内设置水、电、燃气、通信等管线和其他市政设施，", "符合", "景观和相关安全规范要求", []⟩
theorem rule_fdcc39418e9d_12 (e : Evidence) :
    review check_fdcc39418e9d_12 e = .unmet ↔ gap check_fdcc39418e9d_12 e :=
  gap_iff check_fdcc39418e9d_12 e
example : tests check_fdcc39418e9d_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第九条（节选）　农贸市场专项规划应当符合国土空间总体规划，
规划方案核对
-/
def check_6182c57cd7c0_9 : Rule := ⟨.planning, "农贸市场专项规划", "符合", "国土空间总体规划", []⟩
theorem rule_6182c57cd7c0_9 (e : Evidence) :
    review check_6182c57cd7c0_9 e = .unmet ↔ gap check_6182c57cd7c0_9 e :=
  gap_iff check_6182c57cd7c0_9 e
example : tests check_6182c57cd7c0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第十三条（节选）　新建、改建和扩建的农贸市场，应当符合农贸市场专项规划和农贸市场建设规范。
标准规范核对
-/
def check_6182c57cd7c0_13 : Rule := ⟨.technical, "新建、改建和扩建的农贸市场，", "符合", "农贸市场专项规划和农贸市场建设规范", []⟩
theorem rule_6182c57cd7c0_13 (e : Evidence) :
    review check_6182c57cd7c0_13 e = .unmet ↔ gap check_6182c57cd7c0_13 e :=
  gap_iff check_6182c57cd7c0_13 e
example : tests check_6182c57cd7c0_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第二十条（节选）　临时销售少量自产农产品、农副产品的农民应当遵守农贸市场管理制度，
规定要求核对
-/
def check_6182c57cd7c0_20 : Rule := ⟨.provisions, "临时销售少量自产农产品、农副产品的农民", "遵守", "农贸市场管理制度", []⟩
theorem rule_6182c57cd7c0_20 (e : Evidence) :
    review check_6182c57cd7c0_20 e = .unmet ↔ gap check_6182c57cd7c0_20 e :=
  gap_iff check_6182c57cd7c0_20 e
example : tests check_6182c57cd7c0_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三条（节选）　在历史文化名城的保护中，应当遵循科学规划、分类管理、严格保护、合理利用的原则，
并列原则核对
-/
def check_9134ee6f3886_3 : Rule := ⟨.principles, "在历史文化名城的保护中，", "遵循", "科学规划", ["分类管理", "严格保护", "合理利用"]⟩
theorem rule_9134ee6f3886_3 (e : Evidence) :
    review check_9134ee6f3886_3 e = .unmet ↔ gap check_9134ee6f3886_3 e :=
  gap_iff check_9134ee6f3886_3 e
example : tests check_9134ee6f3886_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第二十四条（节选）　相应区域的控制性详细规划应当符合历史文化名城保护规划、各类保护对象的保护规划中的要求，
规定要求核对
-/
def check_9134ee6f3886_24 : Rule := ⟨.provisions, "相应区域的控制性详细规划", "符合", "历史文化名城保护规划、各类保护对象的保护规划中的要求", []⟩
theorem rule_9134ee6f3886_24 (e : Evidence) :
    review check_9134ee6f3886_24 e = .unmet ↔ gap check_9134ee6f3886_24 e :=
  gap_iff check_9134ee6f3886_24 e
example : tests check_9134ee6f3886_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十一条（节选）　城市公园绿地及道路绿地布局应当坚持绿地面积与位置统筹安排、分布合理的原则。
并列原则核对
-/
def check_ee089d6b8452_11 : Rule := ⟨.principles, "城市公园绿地及道路绿地布局", "坚持", "绿地面积与位置统筹安排", ["分布合理"]⟩
theorem rule_ee089d6b8452_11 (e : Evidence) :
    review check_ee089d6b8452_11 e = .unmet ↔ gap check_ee089d6b8452_11 e :=
  gap_iff check_ee089d6b8452_11 e
example : tests check_ee089d6b8452_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第四条（节选）　充电基础设施建设应当坚持科学布局、适度超前、创新融合、安全便捷的原则。
并列原则核对
-/
def check_3d6189a46710_4 : Rule := ⟨.principles, "充电基础设施建设", "坚持", "科学布局", ["适度超前", "创新融合", "安全便捷"]⟩
theorem rule_3d6189a46710_4 (e : Evidence) :
    review check_3d6189a46710_4 e = .unmet ↔ gap check_3d6189a46710_4 e :=
  gap_iff check_3d6189a46710_4 e
example : tests check_3d6189a46710_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第十四条（节选）　建设机械式立体停车场应当符合相关安全规定，
规定要求核对
-/
def check_892e1d1ea7c3_14 : Rule := ⟨.provisions, "建设机械式立体停车场", "符合", "相关安全规定", []⟩
theorem rule_892e1d1ea7c3_14 (e : Evidence) :
    review check_892e1d1ea7c3_14 e = .unmet ↔ gap check_892e1d1ea7c3_14 e :=
  gap_iff check_892e1d1ea7c3_14 e
example : tests check_892e1d1ea7c3_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十二条（节选）　开发利用柳江流域生态环境保护范围内的水资源、土地、森林、溶洞、山岭、洲岛、湿地、滩涂等自然资源，应当符合柳江流域生态环境保护规划、河道岸线保护和利用规划，
规划方案核对
-/
def check_ced97e37df00_42 : Rule := ⟨.planning, "开发利用柳江流域生态环境保护范围内的水资源、土地、森林、溶洞、山岭、洲岛、湿地、滩涂等自然资源，", "符合", "柳江流域生态环境保护规划、河道岸线保护和利用规划", []⟩
theorem rule_ced97e37df00_42 (e : Evidence) :
    review check_ced97e37df00_42 e = .unmet ↔ gap check_ced97e37df00_42 e :=
  gap_iff check_ced97e37df00_42 e
example : tests check_ced97e37df00_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
