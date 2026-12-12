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

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第四条（节选）　任何单位和个人不得涂改、伪造或非法印制房屋权属证书。
普遍禁止
-/
def check_20d1ccc376ad_4 : Rule := ⟨.publicActors, "任何单位和个人", "涂改、伪造或非法印制房屋权属证书", true⟩
theorem rule_20d1ccc376ad_4 (xs : List Entry) :
    review check_20d1ccc376ad_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20d1ccc376ad_4 x :=
  witness _ _
example : tests check_20d1ccc376ad_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三十四条（节选）　任何单位和个人不得阻碍修缮房屋。
普遍禁止
-/
def check_20d1ccc376ad_34 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍修缮房屋", true⟩
theorem rule_20d1ccc376ad_34 (xs : List Entry) :
    review check_20d1ccc376ad_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20d1ccc376ad_34 x :=
  witness _ _
example : tests check_20d1ccc376ad_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第四十条（节选）　任何单位和个人不得阻碍危房排险措施的实施。
普遍禁止
-/
def check_20d1ccc376ad_40 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍危房排险措施的实施", true⟩
theorem rule_20d1ccc376ad_40 (xs : List Entry) :
    review check_20d1ccc376ad_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20d1ccc376ad_40 x :=
  witness _ _
example : tests check_20d1ccc376ad_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十九条（节选）　任何单位和个人不得擅自改变。
普遍禁止
-/
def check_2665932de1b0_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变", true⟩
theorem rule_2665932de1b0_19 (xs : List Entry) :
    review check_2665932de1b0_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2665932de1b0_19 x :=
  witness _ _
example : tests check_2665932de1b0_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第二十六条（节选）　地方各级人民政府应当采取多种方式，给予社区、行政村公共就业服务机构基层服务窗口经费支持，保证基层劳动保障平台开展就业服务工作需要。
各级职责
-/
def check_95bc22e31300_26 : Rule := ⟨.localLevels, "地方各级人民政府", "采取多种方式，给予社区、行政村公共就业服务机构基层服务窗口经费支持，保证基层劳动保障平台开展就业服务工作需要", false⟩
theorem rule_95bc22e31300_26 (xs : List Entry) :
    review check_95bc22e31300_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95bc22e31300_26 x :=
  witness _ _
example : tests check_95bc22e31300_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和精神文明建设指导委员会及办事机构要求，做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_757fea11c5aa_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和精神文明建设指导委员会及办事机构要求，做好本辖区文明行为促进工作", false⟩
theorem rule_757fea11c5aa_5 (xs : List Entry) :
    review check_757fea11c5aa_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_757fea11c5aa_5 x :=
  witness _ _
example : tests check_757fea11c5aa_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第六条（节选）　任何组织和个人都不得擅自扣押、没收和损毁《残疾人证》。
普遍禁止
-/
def check_c08150552c65_6 : Rule := ⟨.publicActors, "任何组织和个人都", "擅自扣押、没收和损毁《残疾人证》", true⟩
theorem rule_c08150552c65_6 (xs : List Entry) :
    review check_c08150552c65_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c08150552c65_6 x :=
  witness _ _
example : tests check_c08150552c65_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第十五条（节选）　任何组织或者个人不得擅自迁移气象台站。
普遍禁止
-/
def check_85c3ef75d930_15 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自迁移气象台站", true⟩
theorem rule_85c3ef75d930_15 (xs : List Entry) :
    review check_85c3ef75d930_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85c3ef75d930_15 x :=
  witness _ _
example : tests check_85c3ef75d930_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当设立专（兼）职的环保人员，协助有关部门做好辖区内水污染防治工作。
乡镇和街道职责
-/
def check_cc71a3922a2c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "设立专（兼）职的环保人员，协助有关部门做好辖区内水污染防治工作", false⟩
theorem rule_cc71a3922a2c_4 (xs : List Entry) :
    review check_cc71a3922a2c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc71a3922a2c_4 x :=
  witness _ _
example : tests check_cc71a3922a2c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十九条（节选）　任何单位或者个人不得破坏、损毁或者阻碍安装监控设施和擅自改动水污染物自动监控设施。
普遍禁止
-/
def check_cc71a3922a2c_19 : Rule := ⟨.publicActors, "任何单位或者个人", "破坏、损毁或者阻碍安装监控设施和擅自改动水污染物自动监控设施", true⟩
theorem rule_cc71a3922a2c_19 (xs : List Entry) :
    review check_cc71a3922a2c_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc71a3922a2c_19 x :=
  witness _ _
example : tests check_cc71a3922a2c_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十六条（节选）　任何单位和个人不得利用雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾废弃物。
普遍禁止
-/
def check_cc71a3922a2c_36 : Rule := ⟨.publicActors, "任何单位和个人", "利用雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾废弃物", true⟩
theorem rule_cc71a3922a2c_36 (xs : List Entry) :
    review check_cc71a3922a2c_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc71a3922a2c_36 x :=
  witness _ _
example : tests check_cc71a3922a2c_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当做好本辖区法治宣传教育工作，指导和支持村民委员会、居民委员会开展法治宣传教育。
乡镇和街道职责
-/
def check_8e2d0f0f9375_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区法治宣传教育工作，指导和支持村民委员会、居民委员会开展法治宣传教育", false⟩
theorem rule_8e2d0f0f9375_6 (xs : List Entry) :
    review check_8e2d0f0f9375_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8e2d0f0f9375_6 x :=
  witness _ _
example : tests check_8e2d0f0f9375_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十二条（节选）　居（村）民委员会应当配合乡镇人民政府和街道办事处做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作。
村居委员会职责
-/
def check_b347e2929cd9_22 : Rule := ⟨.committees, "居（村）民委员会", "配合乡镇人民政府和街道办事处做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作", false⟩
theorem rule_b347e2929cd9_22 (xs : List Entry) :
    review check_b347e2929cd9_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b347e2929cd9_22 x :=
  witness _ _
example : tests check_b347e2929cd9_22 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第六条（节选）　任何单位和个人不得擅自变更经批准的电力发展规划。
普遍禁止
-/
def check_fd4160b97f50_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更经批准的电力发展规划", true⟩
theorem rule_fd4160b97f50_6 (xs : List Entry) :
    review check_fd4160b97f50_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd4160b97f50_6 x :=
  witness _ _
example : tests check_fd4160b97f50_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第十三条（节选）　任何单位和个人不得移动、损坏安全标志。
普遍禁止
-/
def check_fd4160b97f50_13 : Rule := ⟨.publicActors, "任何单位和个人", "移动、损坏安全标志", true⟩
theorem rule_fd4160b97f50_13 (xs : List Entry) :
    review check_fd4160b97f50_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd4160b97f50_13 x :=
  witness _ _
example : tests check_fd4160b97f50_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十五条（节选）　县级以上人民政府文化和旅游、退役军人事务、住房和城乡建设等行政主管部门应当根据各自职责分工，与相关红色资源保护责任人签订保护协议。
县级以上职责
-/
def check_1358dffe842e_15 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游、退役军人事务、住房和城乡建设等行政主管部门", "根据各自职责分工，与相关红色资源保护责任人签订保护协议", false⟩
theorem rule_1358dffe842e_15 (xs : List Entry) :
    review check_1358dffe842e_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1358dffe842e_15 x :=
  witness _ _
example : tests check_1358dffe842e_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十七条（节选）　乡镇人民政府和街道办事处应当加强辖区内红色旧址、遗址、纪念设施或者场所的秩序管理，并对周边道路、街区景观进行环境综合整治。
乡镇和街道职责
-/
def check_1358dffe842e_17 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "加强辖区内红色旧址、遗址、纪念设施或者场所的秩序管理，并对周边道路、街区景观进行环境综合整治", false⟩
theorem rule_1358dffe842e_17 (xs : List Entry) :
    review check_1358dffe842e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1358dffe842e_17 x :=
  witness _ _
example : tests check_1358dffe842e_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第四条（节选）　村（居）民委员会应当做好本区域内的饮用水水源保护工作，制订保护饮用水水源的村规民约、居民公约，引导村（居）民参与饮用水水源保护工作。
村居委员会职责
-/
def check_ddc9b75de941_4 : Rule := ⟨.committees, "村（居）民委员会", "做好本区域内的饮用水水源保护工作，制订保护饮用水水源的村规民约、居民公约，引导村（居）民参与饮用水水源保护工作", false⟩
theorem rule_ddc9b75de941_4 (xs : List Entry) :
    review check_ddc9b75de941_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddc9b75de941_4 x :=
  witness _ _
example : tests check_ddc9b75de941_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第七条（节选）　任何单位和个人不得损毁、涂改或者擅自移动水源保护区及准保护区地理界标、警示标志、隔离防护等设施。
普遍禁止
-/
def check_ddc9b75de941_7 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动水源保护区及准保护区地理界标、警示标志、隔离防护等设施", true⟩
theorem rule_ddc9b75de941_7 (xs : List Entry) :
    review check_ddc9b75de941_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ddc9b75de941_7 x :=
  witness _ _
example : tests check_ddc9b75de941_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
