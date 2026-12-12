import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第二十五条（节选）　茶叶衍生品的加工应当符合法律法规和相关技术标准规定。
规定要求核对
-/
def check_11821b26a3c3_25 : Rule := ⟨.provisions, "茶叶衍生品的加工", "符合", "法律法规和相关技术标准规定", []⟩
theorem rule_11821b26a3c3_25 (e : Evidence) :
    review check_11821b26a3c3_25 e = .unmet ↔ gap check_11821b26a3c3_25 e :=
  gap_iff check_11821b26a3c3_25 e
example : tests check_11821b26a3c3_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第二十二条（节选）　凤凰山区域范围内的建设项目，应当符合凤凰山区域生态环境保护规划，
规划方案核对
-/
def check_fcdadaa00a97_22 : Rule := ⟨.planning, "凤凰山区域范围内的建设项目，", "符合", "凤凰山区域生态环境保护规划", []⟩
theorem rule_fcdadaa00a97_22 (e : Evidence) :
    review check_fcdadaa00a97_22 e = .unmet ↔ gap check_fcdadaa00a97_22 e :=
  gap_iff check_fcdadaa00a97_22 e
example : tests check_fcdadaa00a97_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、分类管理、合理利用的原则，
并列原则核对
-/
def check_c36883064121_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["严格保护", "分类管理", "合理利用"]⟩
theorem rule_c36883064121_3 (e : Evidence) :
    review check_c36883064121_3 e = .unmet ↔ gap check_c36883064121_3 e :=
  gap_iff check_c36883064121_3 e
example : tests check_c36883064121_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十五条（节选）　城市建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，应当符合城市设计要求和容貌标准。
标准规范核对
-/
def check_33d3ab6c70fc_15 : Rule := ⟨.technical, "城市建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，", "符合", "城市设计要求和容貌标准", []⟩
theorem rule_33d3ab6c70fc_15 (e : Evidence) :
    review check_33d3ab6c70fc_15 e = .unmet ↔ gap check_33d3ab6c70fc_15 e :=
  gap_iff check_33d3ab6c70fc_15 e
example : tests check_33d3ab6c70fc_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十五条（节选）　市容和环境卫生作业服务单位对道路和公共场所的清扫、保洁以及收集、运送垃圾，应当符合环境卫生作业规范和环境卫生质量标准，
标准规范核对
-/
def check_33d3ab6c70fc_35 : Rule := ⟨.technical, "市容和环境卫生作业服务单位对道路和公共场所的清扫、保洁以及收集、运送垃圾，", "符合", "环境卫生作业规范和环境卫生质量标准", []⟩
theorem rule_33d3ab6c70fc_35 (e : Evidence) :
    review check_33d3ab6c70fc_35 e = .unmet ↔ gap check_33d3ab6c70fc_35 e :=
  gap_iff check_33d3ab6c70fc_35 e
example : tests check_33d3ab6c70fc_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第二十一条（节选）　支持本市志愿服务组织与周边城市开展跨区域志愿服务协作，跨行政区域开展志愿服务活动时应当遵守国家和当地的相关规定。
规定要求核对
-/
def check_5a4520f509c9_21 : Rule := ⟨.provisions, "支持本市志愿服务组织与周边城市开展跨区域志愿服务协作，跨行政区域开展志愿服务活动时", "遵守", "国家和当地的相关规定", []⟩
theorem rule_5a4520f509c9_21 (e : Evidence) :
    review check_5a4520f509c9_21 e = .unmet ↔ gap check_5a4520f509c9_21 e :=
  gap_iff check_5a4520f509c9_21 e
example : tests check_5a4520f509c9_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十三条（节选）　食品小作坊、食品摊贩等从事生产经营活动，应当符合《中华人民共和国食品安全法》等法律法规规定的与其生产经营规模、条件相适应的食品安全要求，
规定要求核对
-/
def check_2b4f352f131a_33 : Rule := ⟨.provisions, "食品小作坊、食品摊贩等从事生产经营活动，", "符合", "《中华人民共和国食品安全法》等法律法规规定的与其生产经营规模、条件相适应的食品安全要求", []⟩
theorem rule_2b4f352f131a_33 (e : Evidence) :
    review check_2b4f352f131a_33 e = .unmet ↔ gap check_2b4f352f131a_33 e :=
  gap_iff check_2b4f352f131a_33 e
example : tests check_2b4f352f131a_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十四条（节选）　被跨越房屋的物体高度或房屋周边延伸出的物体长度必须符合安全距离的要求。
规定要求核对
-/
def check_741c424fed92_14 : Rule := ⟨.provisions, "被跨越房屋的物体高度或房屋周边延伸出的物体长度", "符合", "安全距离的要求", []⟩
theorem rule_741c424fed92_14 (e : Evidence) :
    review check_741c424fed92_14 e = .unmet ↔ gap check_741c424fed92_14 e :=
  gap_iff check_741c424fed92_14 e
example : tests check_741c424fed92_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十五条（节选）　架空电力线路在计算导线最大风偏情况下距建筑物的水平安全距离、架空电力线路导线在最大弧垂或最大风偏后与树木之间的安全距离，应当符合国家的相关规定。
规定要求核对
-/
def check_741c424fed92_15 : Rule := ⟨.provisions, "架空电力线路在计算导线最大风偏情况下距建筑物的水平安全距离、架空电力线路导线在最大弧垂或最大风偏后与树木之间的安全距离，", "符合", "国家的相关规定", []⟩
theorem rule_741c424fed92_15 (e : Evidence) :
    review check_741c424fed92_15 e = .unmet ↔ gap check_741c424fed92_15 e :=
  gap_iff check_741c424fed92_15 e
example : tests check_741c424fed92_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第十八条（节选）　红色文化资源保护规划应当符合本级行政区域的国土空间规划，
规划方案核对
-/
def check_c27a8ab3f674_18 : Rule := ⟨.planning, "红色文化资源保护规划", "符合", "本级行政区域的国土空间规划", []⟩
theorem rule_c27a8ab3f674_18 (e : Evidence) :
    review check_c27a8ab3f674_18 e = .unmet ↔ gap check_c27a8ab3f674_18 e :=
  gap_iff check_c27a8ab3f674_18 e
example : tests check_c27a8ab3f674_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
