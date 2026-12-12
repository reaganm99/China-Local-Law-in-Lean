import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十八条（节选）　历史建筑、传统风貌建筑的保护责任人应当按照修缮技术规定，对历史建筑、传统风貌建筑进行修缮。
遵照依据核对
-/
def check_44cd8f29d895_28 : Rule := ⟨"历史建筑、传统风貌建筑的保护责任人", .source, "按照", "修缮技术规定", "对历史建筑、传统风貌建筑进行修缮"⟩
theorem rule_44cd8f29d895_28 (e : Evidence) :
    review check_44cd8f29d895_28 e = .met ↔ fulfilled check_44cd8f29d895_28 e :=
  met_iff check_44cd8f29d895_28 e
example : tests check_44cd8f29d895_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第三十五条（节选）　烈士陵园内新建、改建、扩建烈士纪念设施，应当按照国家、省有关规定办理。
遵照依据核对
-/
def check_7f17e2c29315_35 : Rule := ⟨"烈士陵园内新建、改建、扩建烈士纪念设施，", .source, "按照", "国家、省有关规定", "办理"⟩
theorem rule_7f17e2c29315_35 (e : Evidence) :
    review check_7f17e2c29315_35 e = .met ↔ fulfilled check_7f17e2c29315_35 e :=
  met_iff check_7f17e2c29315_35 e
example : tests check_7f17e2c29315_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第四十四条（节选）　凤凰山公园内红色文化资源的保护与利用，应当与长征国家文化公园贵州重点建设区的建设、保护、利用、管理相衔接，
衔接关系核对
-/
def check_7f17e2c29315_44 : Rule := ⟨"凤凰山公园内红色文化资源的保护与利用，", .relation, "与", "长征国家文化公园贵州重点建设区的建设、保护、利用、管理", "相衔接"⟩
theorem rule_7f17e2c29315_44 (e : Evidence) :
    review check_7f17e2c29315_44 e = .met ↔ fulfilled check_7f17e2c29315_44 e :=
  met_iff check_7f17e2c29315_44 e
example : tests check_7f17e2c29315_44 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第二十四条（节选）　燃气经营者应当采取多种形式宣传普及燃气安全法律、法规和安全用气知识；
明示途径核对
-/
def check_4d130ce14541_24 : Rule := ⟨"燃气经营者", .means, "采取", "多种形式", "宣传普及燃气安全法律、法规和安全用气知识"⟩
theorem rule_4d130ce14541_24 (e : Evidence) :
    review check_4d130ce14541_24 e = .met ↔ fulfilled check_4d130ce14541_24 e :=
  met_iff check_4d130ce14541_24 e
example : tests check_4d130ce14541_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十条（节选）　行业协会应当按照章程，加强行业自律和诚信建设，
遵照依据核对
-/
def check_512b1c21eed5_10 : Rule := ⟨"行业协会", .source, "按照", "章程", "加强行业自律和诚信建设"⟩
theorem rule_512b1c21eed5_10 (e : Evidence) :
    review check_512b1c21eed5_10 e = .met ↔ fulfilled check_512b1c21eed5_10 e :=
  met_iff check_512b1c21eed5_10 e
example : tests check_512b1c21eed5_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第九条（节选）　土地利用总体规划、城乡建设规划和风景名胜区规划应当与海龙屯保护管理规划相协调。
协调关系核对
-/
def check_8fba0bbacc4f_9 : Rule := ⟨"土地利用总体规划、城乡建设规划和风景名胜区规划", .relation, "与", "海龙屯保护管理规划", "相协调"⟩
theorem rule_8fba0bbacc4f_9 (e : Evidence) :
    review check_8fba0bbacc4f_9 e = .met ↔ fulfilled check_8fba0bbacc4f_9 e :=
  met_iff check_8fba0bbacc4f_9 e
example : tests check_8fba0bbacc4f_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第十四条（节选）　海龙屯保护范围内经批准建设的建筑物、构筑物，应当与海龙屯历史风貌和自然环境相协调；
协调关系核对
-/
def check_8fba0bbacc4f_14 : Rule := ⟨"海龙屯保护范围内经批准建设的建筑物、构筑物，", .relation, "与", "海龙屯历史风貌和自然环境", "相协调"⟩
theorem rule_8fba0bbacc4f_14 (e : Evidence) :
    review check_8fba0bbacc4f_14 e = .met ↔ fulfilled check_8fba0bbacc4f_14 e :=
  met_iff check_8fba0bbacc4f_14 e
example : tests check_8fba0bbacc4f_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十二条（节选）　湘江水源地、重要河湖功能区应当采取植树造林、封山育林等措施，增加森林植被覆盖，
明示途径核对
-/
def check_1c72648fcff6_22 : Rule := ⟨"湘江水源地、重要河湖功能区", .means, "采取", "植树造林、封山育林等措施", "增加森林植被覆盖"⟩
theorem rule_1c72648fcff6_22 (e : Evidence) :
    review check_1c72648fcff6_22 e = .met ↔ fulfilled check_1c72648fcff6_22 e :=
  met_iff check_1c72648fcff6_22 e
example : tests check_1c72648fcff6_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十七条（节选）　湘江沿岸城镇建设空间应当结合城镇总体规划，因地制宜建设生态岸线。
结合情形核对
-/
def check_1c72648fcff6_27 : Rule := ⟨"湘江沿岸城镇建设空间", .circumstance, "结合", "城镇总体规划", "因地制宜建设生态岸线"⟩
theorem rule_1c72648fcff6_27 (e : Evidence) :
    review check_1c72648fcff6_27 e = .met ↔ fulfilled check_1c72648fcff6_27 e :=
  met_iff check_1c72648fcff6_27 e
example : tests check_1c72648fcff6_27 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
