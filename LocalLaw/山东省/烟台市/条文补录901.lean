import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第二十条（节选）　住宅小区周边道路具备夜间等时段性停车条件、符合安全管理和通行要求的，公安机关交通管理部门可以限定时段允许停车。
条件许可行为
-/
def check_1bd7a1e7e2e0_20 : Rule := ⟨.may, some "住宅小区周边道路具备夜间等时段性停车条件、符合安全管理和通行要求的", some "公安机关交通管理部门", "限定时段允许停车"⟩
theorem rule_1bd7a1e7e2e0_20 (x : Request) :
    basis check_1bd7a1e7e2e0_20 x = .allowed ↔ established check_1bd7a1e7e2e0_20 x :=
  basis_iff check_1bd7a1e7e2e0_20 x
example : tests check_1bd7a1e7e2e0_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_77fa3048e858_53 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或地方性法规中有关规定进行立法后评估"⟩
theorem rule_77fa3048e858_53 (x : Request) :
    basis check_77fa3048e858_53 x = .allowed ↔ established check_77fa3048e858_53 x :=
  basis_iff check_77fa3048e858_53 x
example : tests check_77fa3048e858_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十八条（节选）　对于举报属实的，市、县（市、区）人民政府可以给予奖励。
条件许可行为
-/
def check_7fc810291c8b_28 : Rule := ⟨.may, some "对于举报属实的", some "市、县（市、区）人民政府", "给予奖励"⟩
theorem rule_7fc810291c8b_28 (x : Request) :
    basis check_7fc810291c8b_28 x = .allowed ↔ established check_7fc810291c8b_28 x :=
  basis_iff check_7fc810291c8b_28 x
example : tests check_7fc810291c8b_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第三十三条（节选）　对国有土地上的危险房屋采取大修、翻建等解危措施的，可以依法提取住房公积金。
条件许可行为
-/
def check_07aa9b60418a_33 : Rule := ⟨.may, some "对国有土地上的危险房屋采取大修、翻建等解危措施的", none, "依法提取住房公积金"⟩
theorem rule_07aa9b60418a_33 (x : Request) :
    basis check_07aa9b60418a_33 x = .allowed ↔ established check_07aa9b60418a_33 x :=
  basis_iff check_07aa9b60418a_33 x
example : tests check_07aa9b60418a_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第三十四条（节选）　房屋使用安全责任人无力承担全部或者部分解危费用的，可以向房屋所在地的区（市）住房城乡建设部门提出解危救助申请。
条件许可行为
-/
def check_07aa9b60418a_34 : Rule := ⟨.may, some "房屋使用安全责任人无力承担全部或者部分解危费用的", none, "向房屋所在地的区（市）住房城乡建设部门提出解危救助申请"⟩
theorem rule_07aa9b60418a_34 (x : Request) :
    basis check_07aa9b60418a_34 x = .allowed ↔ established check_07aa9b60418a_34 x :=
  basis_iff check_07aa9b60418a_34 x
example : tests check_07aa9b60418a_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十三条（节选）　对达到国际先进水平、具有重大市场应用前景的，可以制定专项扶持政策。
条件许可行为
-/
def check_fe5095ff7cc8_23 : Rule := ⟨.may, some "对达到国际先进水平、具有重大市场应用前景的", none, "制定专项扶持政策"⟩
theorem rule_fe5095ff7cc8_23 (x : Request) :
    basis check_fe5095ff7cc8_23 x = .allowed ↔ established check_fe5095ff7cc8_23 x :=
  basis_iff check_fe5095ff7cc8_23 x
example : tests check_fe5095ff7cc8_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十八条（节选）　市、区（市）人民政府可以对企业在增加研发投入、设立科学技术研究开发机构、实施核心技术攻关、成果转化等方面予以财政支持。
主体许可行为
-/
def check_fe5095ff7cc8_28 : Rule := ⟨.may, none, some "市、区（市）人民政府", "对企业在增加研发投入、设立科学技术研究开发机构、实施核心技术攻关、成果转化等方面予以财政支持"⟩
theorem rule_fe5095ff7cc8_28 (x : Request) :
    basis check_fe5095ff7cc8_28 x = .allowed ↔ established check_fe5095ff7cc8_28 x :=
  basis_iff check_fe5095ff7cc8_28 x
example : tests check_fe5095ff7cc8_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十四条（节选）　符合国家规定条件的，可以适用个人所得税递延纳税政策。
条件许可行为
-/
def check_fe5095ff7cc8_44 : Rule := ⟨.may, some "符合国家规定条件的", none, "适用个人所得税递延纳税政策"⟩
theorem rule_fe5095ff7cc8_44 (x : Request) :
    basis check_fe5095ff7cc8_44 x = .allowed ↔ established check_fe5095ff7cc8_44 x :=
  basis_iff check_fe5095ff7cc8_44 x
example : tests check_fe5095ff7cc8_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十二条（节选）　非居民用水单位因转产、减产、停产等原因减少用水量的，水行政主管部门或者城市节约用水主管部门可以核减非居民用水单位的用水计划指标。
条件许可行为
-/
def check_6401d47f0ce9_12 : Rule := ⟨.may, some "非居民用水单位因转产、减产、停产等原因减少用水量的", some "水行政主管部门或者城市节约用水主管部门", "核减非居民用水单位的用水计划指标"⟩
theorem rule_6401d47f0ce9_12 (x : Request) :
    basis check_6401d47f0ce9_12 x = .allowed ↔ established check_6401d47f0ce9_12 x :=
  basis_iff check_6401d47f0ce9_12 x
example : tests check_6401d47f0ce9_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
