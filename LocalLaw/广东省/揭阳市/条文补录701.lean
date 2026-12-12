import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十二条（节选）　村（居）民委员会应当协助乡镇人民政府（街道办事处）组织做好辖区内承担植树义务的公民参加全民义务植树活动。
村居委员会职责
-/
def check_1c6400d2e016_12 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府（街道办事处）组织做好辖区内承担植树义务的公民参加全民义务植树活动", false⟩
theorem rule_1c6400d2e016_12 (xs : List Entry) :
    review check_1c6400d2e016_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c6400d2e016_12 x :=
  witness _ _
example : tests check_1c6400d2e016_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当在街巷、居住区选择适当地点组织设置公共信息栏，供有关单位和个人发布便民信息，并负责日常管理和保洁。
乡镇和街道职责
-/
def check_08d869833df1_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在街巷、居住区选择适当地点组织设置公共信息栏，供有关单位和个人发布便民信息，并负责日常管理和保洁", false⟩
theorem rule_08d869833df1_18 (xs : List Entry) :
    review check_08d869833df1_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08d869833df1_18 x :=
  witness _ _
example : tests check_08d869833df1_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第三条（节选）　村（居）民委员会应当协助有关主管部门以及乡镇人民政府、街道办事处开展扬尘污染防治管理工作，及时发现、报告区域内的扬尘污染行为，并配合有关主管部门依法进行处理。
村居委员会职责
-/
def check_0657ce3964f6_3 : Rule := ⟨.committees, "村（居）民委员会", "协助有关主管部门以及乡镇人民政府、街道办事处开展扬尘污染防治管理工作，及时发现、报告区域内的扬尘污染行为，并配合有关主管部门依法进行处理", false⟩
theorem rule_0657ce3964f6_3 (xs : List Entry) :
    review check_0657ce3964f6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0657ce3964f6_3 x :=
  witness _ _
example : tests check_0657ce3964f6_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当负责本辖区内文明行为促进的具体工作，加强文明行为的宣传教育和引导。
乡镇和街道职责
-/
def check_649e66a8f6c7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "负责本辖区内文明行为促进的具体工作，加强文明行为的宣传教育和引导", false⟩
theorem rule_649e66a8f6c7_4 (xs : List Entry) :
    review check_649e66a8f6c7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_649e66a8f6c7_4 x :=
  witness _ _
example : tests check_649e66a8f6c7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第六条（节选）　村民委员会、居民委员会应当做好文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_649e66a8f6c7_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "做好文明行为的宣传、教育和引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_649e66a8f6c7_6 (xs : List Entry) :
    review check_649e66a8f6c7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_649e66a8f6c7_6 x :=
  witness _ _
example : tests check_649e66a8f6c7_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第十六条（节选）　县级以上人民政府文化和旅游主管部门应当指导、支持潮剧表演团体和创作、研究机构以及相关人员加强潮剧剧本的创作，打造潮剧艺术精品，提高潮剧表演的欣赏性和吸引力。
县级以上职责
-/
def check_2b20791d0025_16 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游主管部门", "指导、支持潮剧表演团体和创作、研究机构以及相关人员加强潮剧剧本的创作，打造潮剧艺术精品，提高潮剧表演的欣赏性和吸引力", false⟩
theorem rule_2b20791d0025_16 (xs : List Entry) :
    review check_2b20791d0025_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b20791d0025_16 x :=
  witness _ _
example : tests check_2b20791d0025_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第十八条（节选）　县级以上人民政府文化和旅游、市场监督管理、知识产权保护等主管部门应当依法保障潮剧表演团体、传承研究机构、代表性传承人等的合法权益，指导支持有关单位和个人依法维护其著作权、商标权、专利权等知识产权。
县级以上职责
-/
def check_2b20791d0025_18 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游、市场监督管理、知识产权保护等主管部门", "依法保障潮剧表演团体、传承研究机构、代表性传承人等的合法权益，指导支持有关单位和个人依法维护其著作权、商标权、专利权等知识产权", false⟩
theorem rule_2b20791d0025_18 (xs : List Entry) :
    review check_2b20791d0025_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b20791d0025_18 x :=
  witness _ _
example : tests check_2b20791d0025_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第六条（节选）　村民委员会、居民委员会应当协助各级人民政府和有关部门做好本居住区域内烟花爆竹燃放安全管理工作。
村居委员会职责
-/
def check_8d1266d5c659_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助各级人民政府和有关部门做好本居住区域内烟花爆竹燃放安全管理工作", false⟩
theorem rule_8d1266d5c659_6 (xs : List Entry) :
    review check_8d1266d5c659_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d1266d5c659_6 x :=
  witness _ _
example : tests check_8d1266d5c659_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第十四条（节选）　县级以上人民政府文化和旅游、退役军人事务、住房和城乡建设等主管部门应当根据各自职责分工，与相关红色资源保护责任人签订保护协议。
县级以上职责
-/
def check_07b05795941d_14 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游、退役军人事务、住房和城乡建设等主管部门", "根据各自职责分工，与相关红色资源保护责任人签订保护协议", false⟩
theorem rule_07b05795941d_14 (xs : List Entry) :
    review check_07b05795941d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07b05795941d_14 x :=
  witness _ _
example : tests check_07b05795941d_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第二十六条（节选）　县级以上人民政府应当科学划定畜禽养殖禁养区、限养区，依法制定禁养区、限养区内畜禽养殖业清理整治方案，并向社会公布后组织实施。
县级以上职责
-/
def check_ff3fc6fe5f77_26 : Rule := ⟨.countyUp, "县级以上人民政府", "科学划定畜禽养殖禁养区、限养区，依法制定禁养区、限养区内畜禽养殖业清理整治方案，并向社会公布后组织实施", false⟩
theorem rule_ff3fc6fe5f77_26 (xs : List Entry) :
    review check_ff3fc6fe5f77_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff3fc6fe5f77_26 x :=
  witness _ _
example : tests check_ff3fc6fe5f77_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
