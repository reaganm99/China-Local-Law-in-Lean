import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十三条（节选）　鼓励科研机构、高等学校支持本单位的科技人员以兼职、挂职、参与项目合作等形式到中小企业从事产学研合作和科技成果转化活动，并按照国家有关规定取得相应报酬。
单类引用要求核对
-/
def check_f3e718aa6b43_23 : Rule :=
  ⟨"鼓励科研机构、高等学校支持本单位的科技人员以兼职、挂职、参与项目合作等形式到中小企业从事产学研合作和科技成果转化活动，并", "按照国家有关规定", .national, none, "取得相应报酬"⟩
theorem rule_f3e718aa6b43_23 (e : Evidence) :
    review check_f3e718aa6b43_23 e = .conforms ↔ aligned check_f3e718aa6b43_23 e :=
  aligned_iff check_f3e718aa6b43_23 e
example : tests check_f3e718aa6b43_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十五条（节选）　具有重要历史文化价值、体现中华历史文脉以及有重大社会影响的国内著名自然地理实体的命名，按照国家和省有关规定办理。
两类引用要求核对
-/
def check_38bfce2b8504_15 : Rule :=
  ⟨"具有重要历史文化价值、体现中华历史文脉以及有重大社会影响的国内著名自然地理实体的命名，", "按照国家和省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_38bfce2b8504_15 (e : Evidence) :
    review check_38bfce2b8504_15 e = .conforms ↔ aligned check_38bfce2b8504_15 e :=
  aligned_iff check_38bfce2b8504_15 e
example : tests check_38bfce2b8504_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十七条（节选）　见义勇为人员因见义勇为获得的奖金、抚恤金、补助金、慰问金和奖品，按照国家规定享受税收优惠；
单类引用要求核对
-/
def check_58f8394d5e5b_37 : Rule :=
  ⟨"见义勇为人员因见义勇为获得的奖金、抚恤金、补助金、慰问金和奖品，", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_58f8394d5e5b_37 (e : Evidence) :
    review check_58f8394d5e5b_37 e = .conforms ↔ aligned check_58f8394d5e5b_37 e :=
  aligned_iff check_58f8394d5e5b_37 e
example : tests check_58f8394d5e5b_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第七条（节选）　总督学、副总督学的设立以及专职督学、兼职督学的配备，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_a851c0dc8868_7 : Rule :=
  ⟨"总督学、副总督学的设立以及专职督学、兼职督学的配备，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_a851c0dc8868_7 (e : Evidence) :
    review check_a851c0dc8868_7 e = .conforms ↔ aligned check_a851c0dc8868_7 e :=
  aligned_iff check_a851c0dc8868_7 e
example : tests check_a851c0dc8868_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三十六条（节选）　数据主管部门、城市运行管理单位及有关部门应当优化各类基础数据库、业务资源数据库和相关专题库，构建标准统一、布局合理、管理协同、安全可靠的全市一体化大数据资源体系，依法促进数据高效共享和开发利用，按照国家和省有关规定推进与国家、省数据平台数据双向共享。
两类引用要求核对
-/
def check_0274cc242b2c_36 : Rule :=
  ⟨"数据主管部门、城市运行管理单位及有关部门应当优化各类基础数据库、业务资源数据库和相关专题库，构建标准统一、布局合理、管理协同、安全可靠的全市一体化大数据资源体系，依法促进数据高效共享和开发利用，", "按照国家和省有关规定", .national, (some .provincial), "推进与国家、省数据平台数据双向共享"⟩
theorem rule_0274cc242b2c_36 (e : Evidence) :
    review check_0274cc242b2c_36 e = .conforms ↔ aligned check_0274cc242b2c_36 e :=
  aligned_iff check_0274cc242b2c_36 e
example : tests check_0274cc242b2c_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十九条（节选）　数据处理者委托他人代为处理数据的，应当监督受托方履行数据安全保护义务，受托方应当依照法律、法规的规定履行数据安全保护义务。
两类引用要求核对
-/
def check_e2b87a45285a_39 : Rule :=
  ⟨"数据处理者委托他人代为处理数据的，应当监督受托方履行数据安全保护义务，受托方应当", "依照法律、法规的规定", .laws, (some .regulations), "履行数据安全保护义务"⟩
theorem rule_e2b87a45285a_39 (e : Evidence) :
    review check_e2b87a45285a_39 e = .conforms ↔ aligned check_e2b87a45285a_39 e :=
  aligned_iff check_e2b87a45285a_39 e
example : tests check_e2b87a45285a_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十七条（节选）　企业从事核心技术、共性技术和公共技术研究或者开发新技术、新产品、新工艺，提供技术开发、技术转让和与之相关的技术咨询、技术服务，按照国家规定享受研究开发费用税前加计扣除、科研仪器设备加速折旧等增值税及所得税减免优惠。
单类引用要求核对
-/
def check_89eadd110cc4_17 : Rule :=
  ⟨"企业从事核心技术、共性技术和公共技术研究或者开发新技术、新产品、新工艺，提供技术开发、技术转让和与之相关的技术咨询、技术服务，", "按照国家规定", .national, none, "享受研究开发费用税前加计扣除、科研仪器设备加速折旧等增值税及所得税减免优惠"⟩
theorem rule_89eadd110cc4_17 (e : Evidence) :
    review check_89eadd110cc4_17 e = .conforms ↔ aligned check_89eadd110cc4_17 e :=
  aligned_iff check_89eadd110cc4_17 e
example : tests check_89eadd110cc4_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
