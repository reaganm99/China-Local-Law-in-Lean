import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第十六条（节选）　城市交通、市政、园林绿化、消防、地下空间开发等有关专项规划，应当与保护规划相协调。
协调关系核对
-/
def check_336cf44b95eb_16 : Rule := ⟨"城市交通、市政、园林绿化、消防、地下空间开发等有关专项规划，", .relation, "与", "保护规划", "相协调"⟩
theorem rule_336cf44b95eb_16 (e : Evidence) :
    review check_336cf44b95eb_16 e = .met ↔ fulfilled check_336cf44b95eb_16 e :=
  met_iff check_336cf44b95eb_16 e
example : tests check_336cf44b95eb_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第九条（节选）　市、县级文化行政主管部门应当按照普查工作技术规范，每五年组织一次井盐历史文化资源的普查。
遵照依据核对
-/
def check_15d61d2c412f_9 : Rule := ⟨"市、县级文化行政主管部门", .source, "按照", "普查工作技术规范", "每五年组织一次井盐历史文化资源的普查"⟩
theorem rule_15d61d2c412f_9 (e : Evidence) :
    review check_15d61d2c412f_9 e = .met ↔ fulfilled check_15d61d2c412f_9 e :=
  met_iff check_15d61d2c412f_9 e
example : tests check_15d61d2c412f_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十八条（节选）　利用井盐历史文化资源，应当与其历史价值、文化内涵、原有功能、内部结构相适应，
适应关系核对
-/
def check_15d61d2c412f_28 : Rule := ⟨"利用井盐历史文化资源，", .relation, "与", "其历史价值、文化内涵、原有功能、内部结构", "相适应"⟩
theorem rule_15d61d2c412f_28 (e : Evidence) :
    review check_15d61d2c412f_28 e = .met ↔ fulfilled check_15d61d2c412f_28 e :=
  met_iff check_15d61d2c412f_28 e
example : tests check_15d61d2c412f_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第三十一条（节选）　市、县级精神文明建设指导机构、有关部门及其他组织应当通过开办道德讲堂、农民夜校、市民学校等方式，培育和引导公民养成文明行为习惯。
明示途径核对
-/
def check_268e43b731d9_31 : Rule := ⟨"市、县级精神文明建设指导机构、有关部门及其他组织", .means, "通过", "开办道德讲堂、农民夜校、市民学校等方式", "培育和引导公民养成文明行为习惯"⟩
theorem rule_268e43b731d9_31 (e : Evidence) :
    review check_268e43b731d9_31 e = .met ↔ fulfilled check_268e43b731d9_31 e :=
  met_iff check_268e43b731d9_31 e
example : tests check_268e43b731d9_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第二十五条（节选）　承接新建物业前，物业服务人和建设单位在新建物业竣工验收后，应当按照国家、省相关规定和前期物业服务合同的约定，共同对物业共有部分和其相应的物业档案进行查验。
遵照依据核对
-/
def check_7e556fc8ed1b_25 : Rule := ⟨"承接新建物业前，物业服务人和建设单位在新建物业竣工验收后，", .source, "按照", "国家、省相关规定和前期物业服务合同的约定", "共同对物业共有部分和其相应的物业档案进行查验"⟩
theorem rule_7e556fc8ed1b_25 (e : Evidence) :
    review check_7e556fc8ed1b_25 e = .met ↔ fulfilled check_7e556fc8ed1b_25 e :=
  met_iff check_7e556fc8ed1b_25 e
example : tests check_7e556fc8ed1b_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第十二条（节选）　编制其他专项规划，应当与集中式饮用水水源地保护规划相衔接。
衔接关系核对
-/
def check_82603b88909e_12 : Rule := ⟨"编制其他专项规划，", .relation, "与", "集中式饮用水水源地保护规划", "相衔接"⟩
theorem rule_82603b88909e_12 (e : Evidence) :
    review check_82603b88909e_12 e = .met ↔ fulfilled check_82603b88909e_12 e :=
  met_iff check_82603b88909e_12 e
example : tests check_82603b88909e_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
