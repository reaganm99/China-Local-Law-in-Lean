import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第三条（节选）　产业工人队伍服务促进工作应当坚持中国共产党的领导，坚持政府主导、工会推动、社会协同的原则，
多项原则分项复核
-/
def check_4877aba88b40_3 : Rule :=
  ⟨"产业工人队伍服务促进工作应当坚持中国共产党的领导，", "坚持", "政府主导", "工会推动", ["社会协同"]⟩
theorem rule_4877aba88b40_3 (e : Evidence) :
    review check_4877aba88b40_3 e = .met ↔ confirmed check_4877aba88b40_3 e :=
  met_iff check_4877aba88b40_3 e
example : tests check_4877aba88b40_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第二条（节选）　公园、绿化广场坚持统一规划、分级分类建设和管理的原则。
并列原则分项复核
-/
def check_6ed1ba1ef240_2 : Rule :=
  ⟨"公园、绿化广场", "坚持", "统一规划", "分级分类建设和管理", []⟩
theorem rule_6ed1ba1ef240_2 (e : Evidence) :
    review check_6ed1ba1ef240_2 e = .met ↔ confirmed check_6ed1ba1ef240_2 e :=
  met_iff check_6ed1ba1ef240_2 e
example : tests check_6ed1ba1ef240_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四条（节选）　城市轨道交通属于市政公用事业，实行企业化经营，遵循政府主导、统筹规划、优先发展、安全便捷、规范服务的原则。
多项原则分项复核
-/
def check_eb030e4753ed_4 : Rule :=
  ⟨"城市轨道交通属于市政公用事业，实行企业化经营，", "遵循", "政府主导", "统筹规划", ["优先发展", "安全便捷", "规范服务"]⟩
theorem rule_eb030e4753ed_4 (e : Evidence) :
    review check_eb030e4753ed_4 e = .met ↔ confirmed check_eb030e4753ed_4 e :=
  met_iff check_eb030e4753ed_4 e
example : tests check_eb030e4753ed_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第三条（节选）　建设工程抗震管理工作坚持以人为本、安全第一、规划先行、预防为主、防治结合的原则。
多项原则分项复核
-/
def check_d8e6ea65a6e3_3 : Rule :=
  ⟨"建设工程抗震管理工作", "坚持", "以人为本", "安全第一", ["规划先行", "预防为主", "防治结合"]⟩
theorem rule_d8e6ea65a6e3_3 (e : Evidence) :
    review check_d8e6ea65a6e3_3 e = .met ↔ confirmed check_d8e6ea65a6e3_3 e :=
  met_iff check_d8e6ea65a6e3_3 e
example : tests check_d8e6ea65a6e3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第三条（节选）　维修资金属于业主所有，实行统一归集、专户存储、专款专用、业主决策、政府监督的原则。
多项原则分项复核
-/
def check_cc57744a5e67_3 : Rule :=
  ⟨"维修资金属于业主所有，", "实行", "统一归集", "专户存储", ["专款专用", "业主决策", "政府监督"]⟩
theorem rule_cc57744a5e67_3 (e : Evidence) :
    review check_cc57744a5e67_3 e = .met ↔ confirmed check_cc57744a5e67_3 e :=
  met_iff check_cc57744a5e67_3 e
example : tests check_cc57744a5e67_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第三条（节选）　政府数据共享开放应当以问题和需求为导向，遵循统筹规划、全面推进、统一标准、便捷高效、主动提供、无偿服务、依法管理、安全可控的原则。
多项原则分项复核
-/
def check_d1a988b059d1_3 : Rule :=
  ⟨"政府数据共享开放应当以问题和需求为导向，", "遵循", "统筹规划", "全面推进", ["统一标准", "便捷高效", "主动提供", "无偿服务", "依法管理", "安全可控"]⟩
theorem rule_d1a988b059d1_3 (e : Evidence) :
    review check_d1a988b059d1_3 e = .met ↔ confirmed check_d1a988b059d1_3 e :=
  met_iff check_d1a988b059d1_3 e
example : tests check_d1a988b059d1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第三条（节选）　算力产业发展遵循统筹规划、市场主导、开放合作、创新驱动、集约高效、绿色低碳和安全可靠的原则。
多项原则分项复核
-/
def check_3df7a14eb5b1_3 : Rule :=
  ⟨"算力产业发展", "遵循", "统筹规划", "市场主导", ["开放合作", "创新驱动", "集约高效", "绿色低碳和安全可靠"]⟩
theorem rule_3df7a14eb5b1_3 (e : Evidence) :
    review check_3df7a14eb5b1_3 e = .met ↔ confirmed check_3df7a14eb5b1_3 e :=
  met_iff check_3df7a14eb5b1_3 e
example : tests check_3df7a14eb5b1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二条（节选）　街道办事处工作坚持以人为本、依法行政、优质服务、公开便民、精细管理、改革创新的原则，
多项原则分项复核
-/
def check_84d00649208b_2 : Rule :=
  ⟨"街道办事处工作", "坚持", "以人为本", "依法行政", ["优质服务", "公开便民", "精细管理", "改革创新"]⟩
theorem rule_84d00649208b_2 (e : Evidence) :
    review check_84d00649208b_2 e = .met ↔ confirmed check_84d00649208b_2 e :=
  met_iff check_84d00649208b_2 e
example : tests check_84d00649208b_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三条（节选）　道路交通安全管理坚持以人为本、安全第一、预防为主和共治共享的原则，
多项原则分项复核
-/
def check_ff29260a9f8b_3 : Rule :=
  ⟨"道路交通安全管理", "坚持", "以人为本", "安全第一", ["预防为主和共治共享"]⟩
theorem rule_ff29260a9f8b_3 (e : Evidence) :
    review check_ff29260a9f8b_3 e = .met ↔ confirmed check_ff29260a9f8b_3 e :=
  met_iff check_ff29260a9f8b_3 e
example : tests check_ff29260a9f8b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第五条（节选）　综保区的建设发展，应当坚持市场化、国际化、法治化方向，遵循创新发展、开放带动、运转高效的原则，
多项原则分项复核
-/
def check_61a23c41406f_5 : Rule :=
  ⟨"综保区的建设发展，应当坚持市场化、国际化、法治化方向，", "遵循", "创新发展", "开放带动", ["运转高效"]⟩
theorem rule_61a23c41406f_5 (e : Evidence) :
    review check_61a23c41406f_5 e = .met ↔ confirmed check_61a23c41406f_5 e :=
  met_iff check_61a23c41406f_5 e
example : tests check_61a23c41406f_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
