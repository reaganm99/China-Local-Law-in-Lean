import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十条（节选）　支持和鼓励化橘红生产经营者根据产品特点设置不同的等级，推进优质优价，促进化橘红产品质量的提高。
政策表述与事项
-/
def check_b07f33457eb2_20 : Rule := ⟨"", [.support, .encourage], .none, "化橘红生产经营者根据产品特点设置不同的等级，推进优质优价，促进化橘红产品质量的提高"⟩
theorem rule_b07f33457eb2_20 (e : Evidence) (cs : List Claim) :
    review check_b07f33457eb2_20 e cs = .matchesText ↔ applies check_b07f33457eb2_20 e cs :=
  matches_iff check_b07f33457eb2_20 e cs
example : tests check_b07f33457eb2_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十五条（节选）　鼓励从事化橘红切片加工的生产者开展果肉资源化利用，对化州柚果肉进行深加工和综合利用。
政策表述与事项
-/
def check_b07f33457eb2_25 : Rule := ⟨"", [.encourage], .none, "从事化橘红切片加工的生产者开展果肉资源化利用，对化州柚果肉进行深加工和综合利用"⟩
theorem rule_b07f33457eb2_25 (e : Evidence) (cs : List Claim) :
    review check_b07f33457eb2_25 e cs = .matchesText ↔ applies check_b07f33457eb2_25 e cs :=
  matches_iff check_b07f33457eb2_25 e cs
example : tests check_b07f33457eb2_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十九条（节选）　鼓励化橘红生产经营者研发新型化橘红产品，推进化橘红产品多样化、特色化发展。
政策表述与事项
-/
def check_b07f33457eb2_29 : Rule := ⟨"", [.encourage], .none, "化橘红生产经营者研发新型化橘红产品，推进化橘红产品多样化、特色化发展"⟩
theorem rule_b07f33457eb2_29 (e : Evidence) (cs : List Claim) :
    review check_b07f33457eb2_29 e cs = .matchesText ↔ applies check_b07f33457eb2_29 e cs :=
  matches_iff check_b07f33457eb2_29 e cs
example : tests check_b07f33457eb2_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第五十四条（节选）　鼓励和倡导商业服务窗口单位、宾馆饭店以及机关、企事业单位附设的内部厕所在工作（营业）时间免费对外开放。
政策表述与事项
-/
def check_7b314c82ae9d_54 : Rule := ⟨"", [.encourage, .advocate], .none, "商业服务窗口单位、宾馆饭店以及机关、企事业单位附设的内部厕所在工作（营业）时间免费对外开放"⟩
theorem rule_7b314c82ae9d_54 (e : Evidence) (cs : List Claim) :
    review check_7b314c82ae9d_54 e cs = .matchesText ↔ applies check_7b314c82ae9d_54 e cs :=
  matches_iff check_7b314c82ae9d_54 e cs
example : tests check_7b314c82ae9d_54 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十五条（节选）　鼓励公民采取合法、适当的方式，在力所能及的范围内实施见义勇为行为。
政策表述与事项
-/
def check_210403cce665_25 : Rule := ⟨"", [.encourage], .none, "公民采取合法、适当的方式，在力所能及的范围内实施见义勇为行为"⟩
theorem rule_210403cce665_25 (e : Evidence) (cs : List Claim) :
    review check_210403cce665_25 e cs = .matchesText ↔ applies check_210403cce665_25 e cs :=
  matches_iff check_210403cce665_25 e cs
example : tests check_210403cce665_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第三十一条（节选）　鼓励新闻媒体刊播公益广告，开办文明行为专题宣传栏目，宣传先进典型，曝光不文明行为，加强舆论监督。
政策表述与事项
-/
def check_210403cce665_31 : Rule := ⟨"", [.encourage], .none, "新闻媒体刊播公益广告，开办文明行为专题宣传栏目，宣传先进典型，曝光不文明行为，加强舆论监督"⟩
theorem rule_210403cce665_31 (e : Evidence) (cs : List Claim) :
    review check_210403cce665_31 e cs = .matchesText ↔ applies check_210403cce665_31 e cs :=
  matches_iff check_210403cce665_31 e cs
example : tests check_210403cce665_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第八条（节选）　鼓励建立村级规划建设管理员制度，负责法律法规政策宣传和农村住房设计通用图集推广应用，协同村民委员会做好相关工作。
政策表述与事项
-/
def check_666a5303770d_8 : Rule := ⟨"", [.encourage], .none, "建立村级规划建设管理员制度，负责法律法规政策宣传和农村住房设计通用图集推广应用，协同村民委员会做好相关工作"⟩
theorem rule_666a5303770d_8 (e : Evidence) (cs : List Claim) :
    review check_666a5303770d_8 e cs = .matchesText ↔ applies check_666a5303770d_8 e cs :=
  matches_iff check_666a5303770d_8 e cs
example : tests check_666a5303770d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四十五条（节选）　鼓励村民建设住宅时结合当地特点，采用优秀建筑工艺，使用绿色节能新技术、新材料、新结构。
政策表述与事项
-/
def check_666a5303770d_45 : Rule := ⟨"", [.encourage], .none, "村民建设住宅时结合当地特点，采用优秀建筑工艺，使用绿色节能新技术、新材料、新结构"⟩
theorem rule_666a5303770d_45 (e : Evidence) (cs : List Claim) :
    review check_666a5303770d_45 e cs = .matchesText ↔ applies check_666a5303770d_45 e cs :=
  matches_iff check_666a5303770d_45 e cs
example : tests check_666a5303770d_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
