import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第八条（节选）　国民经济和社会发展规划以及国土空间规划、开发区和工业园区规划等相关规划的编制，重大建设项目的布局，均应当充分考虑地下水资源条件和保护要求，并按照相关规定组织开展规划水资源论证。
并列行为核对
-/
def check_f5e44d2c5062_8 : Rule := ⟨"国民经济和社会发展规划以及国土空间规划、开发区和工业园区规划等相关规划的编制，重大建设项目的布局，均", "充分考虑地下水资源条件和保护要求", .none, "按照相关规定组织开展规划水资源论证"⟩
theorem rule_f5e44d2c5062_8 (e : Evidence) :
    review check_f5e44d2c5062_8 e = .met ↔ fulfilled check_f5e44d2c5062_8 e :=
  met_iff check_f5e44d2c5062_8 e
example : tests check_f5e44d2c5062_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第九条（节选）　市水行政主管部门应当根据省水行政主管部门下达的地下水取用水总量控制指标和水位控制指标，制定本行政区域内各县（市、区）地下水取用水总量控制指标和水位控制指标，并在此基础上制定地下水年度取用水计划。
并列行为核对
-/
def check_f5e44d2c5062_9 : Rule := ⟨"市水行政主管部门", "根据省水行政主管部门下达的地下水取用水总量控制指标和水位控制指标，制定本行政区域内各县（市、区）地下水取用水总量控制指标和水位控制指标", .none, "在此基础上制定地下水年度取用水计划"⟩
theorem rule_f5e44d2c5062_9 (e : Evidence) :
    review check_f5e44d2c5062_9 e = .met ↔ fulfilled check_f5e44d2c5062_9 e :=
  met_iff check_f5e44d2c5062_9 e
example : tests check_f5e44d2c5062_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十六条（节选）　向市人民代表大会及其常务委员会提出法规案，应当同时提出法规草案文本、说明及其立法依据，并提供必要的参阅资料。
并列行为核对
-/
def check_97292c2c5e99_16 : Rule := ⟨"向市人民代表大会及其常务委员会提出法规案，", "同时提出法规草案文本、说明及其立法依据", .none, "提供必要的参阅资料"⟩
theorem rule_97292c2c5e99_16 (e : Evidence) :
    review check_97292c2c5e99_16 e = .met ↔ fulfilled check_97292c2c5e99_16 e :=
  met_iff check_97292c2c5e99_16 e
example : tests check_97292c2c5e99_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第九条（节选）　城市公共汽车客运经营企业应当建立运营服务质量投诉处理机制并向社会公布，
并列公开核对
-/
def check_d18274ccfc10_9 : Rule := ⟨"城市公共汽车客运经营企业", "建立运营服务质量投诉处理机制", .audience "向社会", "公布"⟩
theorem rule_d18274ccfc10_9 (e : Evidence) :
    review check_d18274ccfc10_9 e = .met ↔ fulfilled check_d18274ccfc10_9 e :=
  met_iff check_d18274ccfc10_9 e
example : tests check_d18274ccfc10_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十六条（节选）　市、县级文化和旅游主管部门应当根据市大运河文化遗产保护规划统一设置大运河物质文化遗产保护标志和保护范围、建设控制地带的边界界桩，并建立大运河物质文化遗产所在地展示系统，
并列行为核对
-/
def check_123e0dc55969_16 : Rule := ⟨"市、县级文化和旅游主管部门", "根据市大运河文化遗产保护规划统一设置大运河物质文化遗产保护标志和保护范围、建设控制地带的边界界桩", .none, "建立大运河物质文化遗产所在地展示系统"⟩
theorem rule_123e0dc55969_16 (e : Evidence) :
    review check_123e0dc55969_16 e = .met ↔ fulfilled check_123e0dc55969_16 e :=
  met_iff check_123e0dc55969_16 e
example : tests check_123e0dc55969_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第十八条（节选）　污水处理设施维护运营单位（以下简称运营单位）应当依照法律、法规和运营合同进行维护运营，按照国家有关规定检测进出水水质、污泥泥质，定期向排水行政主管部门、生态环境主管部门报送污水处理水质和水量、泥量去向和用途、主要污染物削减量等信息，并定期向社会公开。
并列时效核对
-/
def check_f9432a4443f3_18 : Rule := ⟨"污水处理设施维护运营单位（以下简称运营单位）", "依照法律、法规和运营合同进行维护运营，按照国家有关规定检测进出水水质、污泥泥质，定期向排水行政主管部门、生态环境主管部门报送污水处理水质和水量、泥量去向和用途、主要污染物削减量等信息", .timing "定期", "向社会公开"⟩
theorem rule_f9432a4443f3_18 (e : Evidence) :
    review check_f9432a4443f3_18 e = .met ↔ fulfilled check_f9432a4443f3_18 e :=
  met_iff check_f9432a4443f3_18 e
example : tests check_f9432a4443f3_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第十三条（节选）　餐厨垃圾产生者应当在经营场所内设置餐厨垃圾收集容器，并保持餐厨垃圾收集容器完好、密闭、整洁，
并列行为核对
-/
def check_5d81d5b50af1_13 : Rule := ⟨"餐厨垃圾产生者", "在经营场所内设置餐厨垃圾收集容器", .none, "保持餐厨垃圾收集容器完好、密闭、整洁"⟩
theorem rule_5d81d5b50af1_13 (e : Evidence) :
    review check_5d81d5b50af1_13 e = .met ↔ fulfilled check_5d81d5b50af1_13 e :=
  met_iff check_5d81d5b50af1_13 e
example : tests check_5d81d5b50af1_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
