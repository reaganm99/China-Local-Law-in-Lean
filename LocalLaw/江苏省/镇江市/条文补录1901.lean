import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第七条（节选）　鼓励业主大会、业主委员会、建设单位、物业服务企业等委托第三方机构，开展物业项目承接查验、物业服务标准和费用测算、物业服务质量评估等与物业管理相关的活动。
政策表述与事项
-/
def check_d7f796a17a9e_7 : Rule := ⟨"", [.encourage], .none, "业主大会、业主委员会、建设单位、物业服务企业等委托第三方机构，开展物业项目承接查验、物业服务标准和费用测算、物业服务质量评估等与物业管理相关的活动"⟩
theorem rule_d7f796a17a9e_7 (e : Evidence) (cs : List Claim) :
    review check_d7f796a17a9e_7 e cs = .matchesText ↔ applies check_d7f796a17a9e_7 e cs :=
  matches_iff check_d7f796a17a9e_7 e cs
example : tests check_d7f796a17a9e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第四十六条（节选）　鼓励物业服务企业向养老、托幼、家政、快递收发、电动车充电等服务领域延伸，运用新技术、新方法，促进互联网、物联网和人工智能等技术与物业服务的融合，提供定制化产品和个性化服务，并依法保护个人信息安全。
政策表述与事项
-/
def check_d7f796a17a9e_46 : Rule := ⟨"", [.encourage], .none, "物业服务企业向养老、托幼、家政、快递收发、电动车充电等服务领域延伸，运用新技术、新方法，促进互联网、物联网和人工智能等技术与物业服务的融合，提供定制化产品和个性化服务，并依法保护个人信息安全"⟩
theorem rule_d7f796a17a9e_46 (e : Evidence) (cs : List Claim) :
    review check_d7f796a17a9e_46 e cs = .matchesText ↔ applies check_d7f796a17a9e_46 e cs :=
  matches_iff check_d7f796a17a9e_46 e cs
example : tests check_d7f796a17a9e_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第五条（节选）　鼓励依法利用路边绿化经营权、广告经营权等方式筹集社会资金，投资农村公路建设。
政策表述与事项
-/
def check_55469f52a95f_5 : Rule := ⟨"", [.encourage], .none, "依法利用路边绿化经营权、广告经营权等方式筹集社会资金，投资农村公路建设"⟩
theorem rule_55469f52a95f_5 (e : Evidence) (cs : List Claim) :
    review check_55469f52a95f_5 e cs = .matchesText ↔ applies check_55469f52a95f_5 e cs :=
  matches_iff check_55469f52a95f_5 e cs
example : tests check_55469f52a95f_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第三十二条（节选）　鼓励农村公路沿线群众参与乡道、村道日常养护工作，采取个人、家庭分段承包等方式，逐步建立相对稳定的群众性养护队伍。
政策表述与事项
-/
def check_55469f52a95f_32 : Rule := ⟨"", [.encourage], .none, "农村公路沿线群众参与乡道、村道日常养护工作，采取个人、家庭分段承包等方式，逐步建立相对稳定的群众性养护队伍"⟩
theorem rule_55469f52a95f_32 (e : Evidence) (cs : List Claim) :
    review check_55469f52a95f_32 e cs = .matchesText ↔ applies check_55469f52a95f_32 e cs :=
  matches_iff check_55469f52a95f_32 e cs
example : tests check_55469f52a95f_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第三十八条（节选）　鼓励在农村公路建设绿道、步道和自行车专用道等慢行交通设施，建设停车、休憩、观景等服务设施。
政策表述与事项
-/
def check_55469f52a95f_38 : Rule := ⟨"", [.encourage], .none, "在农村公路建设绿道、步道和自行车专用道等慢行交通设施，建设停车、休憩、观景等服务设施"⟩
theorem rule_55469f52a95f_38 (e : Evidence) (cs : List Claim) :
    review check_55469f52a95f_38 e cs = .matchesText ↔ applies check_55469f52a95f_38 e cs :=
  matches_iff check_55469f52a95f_38 e cs
example : tests check_55469f52a95f_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第十五条（节选）　鼓励和支持文化科研机构、高等学校、学术研究团体以及专家学者开展与南朝陵墓石刻相关的科学研究，撰写、收集、整理、编纂和出版与南朝陵墓石刻相关的研究成果。
政策表述与事项
-/
def check_c90b427a2c0c_15 : Rule := ⟨"", [.encourage, .support], .none, "文化科研机构、高等学校、学术研究团体以及专家学者开展与南朝陵墓石刻相关的科学研究，撰写、收集、整理、编纂和出版与南朝陵墓石刻相关的研究成果"⟩
theorem rule_c90b427a2c0c_15 (e : Evidence) (cs : List Claim) :
    review check_c90b427a2c0c_15 e cs = .matchesText ↔ applies check_c90b427a2c0c_15 e cs :=
  matches_iff check_c90b427a2c0c_15 e cs
example : tests check_c90b427a2c0c_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十七条（节选）　鼓励整理、挖掘和利用历史文化资源，开发具有地方传统特色的文化艺术产品；
政策表述与事项
-/
def check_cb9e1d1b3a21_37 : Rule := ⟨"", [.encourage], .none, "整理、挖掘和利用历史文化资源，开发具有地方传统特色的文化艺术产品"⟩
theorem rule_cb9e1d1b3a21_37 (e : Evidence) (cs : List Claim) :
    review check_cb9e1d1b3a21_37 e cs = .matchesText ↔ applies check_cb9e1d1b3a21_37 e cs :=
  matches_iff check_cb9e1d1b3a21_37 e cs
example : tests check_cb9e1d1b3a21_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第十四条（节选）　鼓励和支持慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_a13ccf2e9f5c_14 : Rule := ⟨"", [.encourage, .support], .none, "慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_a13ccf2e9f5c_14 (e : Evidence) (cs : List Claim) :
    review check_a13ccf2e9f5c_14 e cs = .matchesText ↔ applies check_a13ccf2e9f5c_14 e cs :=
  matches_iff check_a13ccf2e9f5c_14 e cs
example : tests check_a13ccf2e9f5c_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第五条（节选）　鼓励、引导、支持社会力量兴办未成年残疾人康复机构，为未成年残疾人提供规范化、专业化、个性化康复服务。
政策表述与事项
-/
def check_f7c25936246c_5 : Rule := ⟨"", [.encourage, .guide, .support], .none, "社会力量兴办未成年残疾人康复机构，为未成年残疾人提供规范化、专业化、个性化康复服务"⟩
theorem rule_f7c25936246c_5 (e : Evidence) (cs : List Claim) :
    review check_f7c25936246c_5 e cs = .matchesText ↔ applies check_f7c25936246c_5 e cs :=
  matches_iff check_f7c25936246c_5 e cs
example : tests check_f7c25936246c_5 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第十四条（节选）　鼓励、支持社会力量为未成年残疾人提供捐助和服务，发展未成年残疾人保障事业。
政策表述与事项
-/
def check_f7c25936246c_14 : Rule := ⟨"", [.encourage, .support], .none, "社会力量为未成年残疾人提供捐助和服务，发展未成年残疾人保障事业"⟩
theorem rule_f7c25936246c_14 (e : Evidence) (cs : List Claim) :
    review check_f7c25936246c_14 e cs = .matchesText ↔ applies check_f7c25936246c_14 e cs :=
  matches_iff check_f7c25936246c_14 e cs
example : tests check_f7c25936246c_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第二十三条（节选）　鼓励档案馆与博物馆、方志馆、图书馆、纪念馆通过相互交换重复件、复制件或者目录，联合举办展览，共同研究、编辑出版有关史料等方式，协作开展档案资源的开发利用。
政策表述与事项
-/
def check_4b1b80d56c97_23 : Rule := ⟨"", [.encourage], .none, "档案馆与博物馆、方志馆、图书馆、纪念馆通过相互交换重复件、复制件或者目录，联合举办展览，共同研究、编辑出版有关史料等方式，协作开展档案资源的开发利用"⟩
theorem rule_4b1b80d56c97_23 (e : Evidence) (cs : List Claim) :
    review check_4b1b80d56c97_23 e cs = .matchesText ↔ applies check_4b1b80d56c97_23 e cs :=
  matches_iff check_4b1b80d56c97_23 e cs
example : tests check_4b1b80d56c97_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第五条（节选）　鼓励、支持消防科学研究和技术创新，推广使用先进的消防设备。
政策表述与事项
-/
def check_5f98bc38da1f_5 : Rule := ⟨"", [.encourage, .support], .none, "消防科学研究和技术创新，推广使用先进的消防设备"⟩
theorem rule_5f98bc38da1f_5 (e : Evidence) (cs : List Claim) :
    review check_5f98bc38da1f_5 e cs = .matchesText ↔ applies check_5f98bc38da1f_5 e cs :=
  matches_iff check_5f98bc38da1f_5 e cs
example : tests check_5f98bc38da1f_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第六条（节选）　鼓励、支持单位和个人参与消防公益事业，开展消防志愿服务活动。
政策表述与事项
-/
def check_5f98bc38da1f_6 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人参与消防公益事业，开展消防志愿服务活动"⟩
theorem rule_5f98bc38da1f_6 (e : Evidence) (cs : List Claim) :
    review check_5f98bc38da1f_6 e cs = .matchesText ↔ applies check_5f98bc38da1f_6 e cs :=
  matches_iff check_5f98bc38da1f_6 e cs
example : tests check_5f98bc38da1f_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十九条（节选）　鼓励非遗代表性传承人在学校开展非物质文化遗产传承、传播活动，在景区、广场、社区等公共场所进行展示、展演。
政策表述与事项
-/
def check_7da007a04c20_19 : Rule := ⟨"", [.encourage], .none, "非遗代表性传承人在学校开展非物质文化遗产传承、传播活动，在景区、广场、社区等公共场所进行展示、展演"⟩
theorem rule_7da007a04c20_19 (e : Evidence) (cs : List Claim) :
    review check_7da007a04c20_19 e cs = .matchesText ↔ applies check_7da007a04c20_19 e cs :=
  matches_iff check_7da007a04c20_19 e cs
example : tests check_7da007a04c20_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十条（节选）　鼓励和支持镇江香醋酿制技艺项目的代表性传承人采取收徒、开办大师工作室等方式，开展传承、传播活动。
政策表述与事项
-/
def check_f257aa95d353_10 : Rule := ⟨"", [.encourage, .support], .none, "镇江香醋酿制技艺项目的代表性传承人采取收徒、开办大师工作室等方式，开展传承、传播活动"⟩
theorem rule_f257aa95d353_10 (e : Evidence) (cs : List Claim) :
    review check_f257aa95d353_10 e cs = .matchesText ↔ applies check_f257aa95d353_10 e cs :=
  matches_iff check_f257aa95d353_10 e cs
example : tests check_f257aa95d353_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
