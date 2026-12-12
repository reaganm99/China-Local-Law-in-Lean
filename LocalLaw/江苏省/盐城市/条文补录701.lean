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

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十二条（节选）　村民委员会、居民委员会应当广泛宣传居家社区养老服务相关法律、法规和政策，教育和引导村（居）民依法履行赡养和扶养义务。
村居委员会职责
-/
def check_b2f8fe3a0bd9_22 : Rule := ⟨.committees, "村民委员会、居民委员会", "广泛宣传居家社区养老服务相关法律、法规和政策，教育和引导村（居）民依法履行赡养和扶养义务", false⟩
theorem rule_b2f8fe3a0bd9_22 (xs : List Entry) :
    review check_b2f8fe3a0bd9_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2f8fe3a0bd9_22 x :=
  witness _ _
example : tests check_b2f8fe3a0bd9_22 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十五条（节选）　村民委员会、居民委员会应当根据需要，科学合理设置秸秆临时堆放点。
村居委员会职责
-/
def check_d2944538e56a_25 : Rule := ⟨.committees, "村民委员会、居民委员会", "根据需要，科学合理设置秸秆临时堆放点", false⟩
theorem rule_d2944538e56a_25 (xs : List Entry) :
    review check_d2944538e56a_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2944538e56a_25 x :=
  witness _ _
example : tests check_d2944538e56a_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十一条（节选）　村民委员会、居民委员会应当加强宣传教育，倡导文明、健康、科学的饮食文化。
村居委员会职责
-/
def check_fed31ad9f2e7_11 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强宣传教育，倡导文明、健康、科学的饮食文化", false⟩
theorem rule_fed31ad9f2e7_11 (xs : List Entry) :
    review check_fed31ad9f2e7_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fed31ad9f2e7_11 x :=
  witness _ _
example : tests check_fed31ad9f2e7_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第二十一条（节选）　任何单位和个人不得违反城乡规划进行建设。
普遍禁止
-/
def check_28c886dec12c_21 : Rule := ⟨.publicActors, "任何单位和个人", "违反城乡规划进行建设", true⟩
theorem rule_28c886dec12c_21 (xs : List Entry) :
    review check_28c886dec12c_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28c886dec12c_21 x :=
  witness _ _
example : tests check_28c886dec12c_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十一条（节选）　村民委员会、居民委员会应当协助做好安全生产宣传教育、监督检查、隐患排查和生产安全事故善后处理工作，并及时向所在地镇人民政府、街道办事处或者有关部门报告发现的安全生产违法行为和事故隐患。
村居委员会职责
-/
def check_0919c8706069_41 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好安全生产宣传教育、监督检查、隐患排查和生产安全事故善后处理工作，并及时向所在地镇人民政府、街道办事处或者有关部门报告发现的安全生产违法行为和事故隐患", false⟩
theorem rule_0919c8706069_41 (xs : List Entry) :
    review check_0919c8706069_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0919c8706069_41 x :=
  witness _ _
example : tests check_0919c8706069_41 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三十一条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧污泥。
普遍禁止
-/
def check_3f62efd9da1e_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧污泥", true⟩
theorem rule_3f62efd9da1e_31 (xs : List Entry) :
    review check_3f62efd9da1e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f62efd9da1e_31 x :=
  witness _ _
example : tests check_3f62efd9da1e_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第六条（节选）　村民委员会、居民委员会应当协助做好文明行为促进工作。
村居委员会职责
-/
def check_cee220edd7db_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好文明行为促进工作", false⟩
theorem rule_cee220edd7db_6 (xs : List Entry) :
    review check_cee220edd7db_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cee220edd7db_6 x :=
  witness _ _
example : tests check_cee220edd7db_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四条（节选）　村民委员会、居民委员会应当依法协助政府以及有关行政主管部门开展残疾人保障工作。
村居委员会职责
-/
def check_2b8fd40a3316_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法协助政府以及有关行政主管部门开展残疾人保障工作", false⟩
theorem rule_2b8fd40a3316_4 (xs : List Entry) :
    review check_2b8fd40a3316_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b8fd40a3316_4 x :=
  witness _ _
example : tests check_2b8fd40a3316_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三条（节选）　村（居）民委员会应当依法履行消防安全职责，协助做好消防安全工作。
村居委员会职责
-/
def check_95551916b0be_3 : Rule := ⟨.committees, "村（居）民委员会", "依法履行消防安全职责，协助做好消防安全工作", false⟩
theorem rule_95551916b0be_3 (xs : List Entry) :
    review check_95551916b0be_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95551916b0be_3 x :=
  witness _ _
example : tests check_95551916b0be_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第四条（节选）　任何单位和个人都应当学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力。
普遍义务
-/
def check_95551916b0be_4 : Rule := ⟨.publicActors, "任何单位和个人都", "学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力", false⟩
theorem rule_95551916b0be_4 (xs : List Entry) :
    review check_95551916b0be_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95551916b0be_4 x :=
  witness _ _
example : tests check_95551916b0be_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第九条（节选）　村民委员会、居民委员会应当配合开展畜禽养殖污染防治宣传工作。
村居委员会职责
-/
def check_7429da386683_9 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合开展畜禽养殖污染防治宣传工作", false⟩
theorem rule_7429da386683_9 (xs : List Entry) :
    review check_7429da386683_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7429da386683_9 x :=
  witness _ _
example : tests check_7429da386683_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十九条（节选）　任何单位和个人不得阻挠供水设施抢修作业。
普遍禁止
-/
def check_10e8fa9cbdc0_39 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠供水设施抢修作业", true⟩
theorem rule_10e8fa9cbdc0_39 (xs : List Entry) :
    review check_10e8fa9cbdc0_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10e8fa9cbdc0_39 x :=
  witness _ _
example : tests check_10e8fa9cbdc0_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十六条（节选）　任何组织和个人不得擅自移动或者破坏黄海湿地保护标志。
普遍禁止
-/
def check_621d53efe274_16 : Rule := ⟨.publicActors, "任何组织和个人", "擅自移动或者破坏黄海湿地保护标志", true⟩
theorem rule_621d53efe274_16 (xs : List Entry) :
    review check_621d53efe274_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_621d53efe274_16 x :=
  witness _ _
example : tests check_621d53efe274_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
