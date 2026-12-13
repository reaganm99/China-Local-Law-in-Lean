import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第三十一条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_85032ca7f8cb_31 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用依据的", []⟩
theorem rule_85032ca7f8cb_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_85032ca7f8cb_31 s xs = hit check_85032ca7f8cb_31.mode ↔
      s = .yes ∧ xs.length = count check_85032ca7f8cb_31 ∧ witness check_85032ca7f8cb_31.mode ∈ xs :=
  hit_iff check_85032ca7f8cb_31 s xs
example : tests check_85032ca7f8cb_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第三十五条（节选）　在城市道路和公共场所举办商业活动应当遵守城市管理行政主管部门制定的规范，并符合下列要求：（一）有符合要求的活动场地；（二）不得影响城市交通和环境卫生；（三）不得使用高音喇叭；（四）取得有关部门批准。
逐项履行和适用性核对
-/
def check_c30e87c6a164_35 : Rule :=
  ⟨"在城市道路和公共场所举办商业活动应当遵守城市管理行政主管部门制定的规范，并符合下列要求：", .joint, "有符合要求的活动场地", "不得影响城市交通和环境卫生", ["不得使用高音喇叭",
   "取得有关部门批准"]⟩
theorem rule_c30e87c6a164_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c30e87c6a164_35 s xs = hit check_c30e87c6a164_35.mode ↔
      s = .yes ∧ xs.length = count check_c30e87c6a164_35 ∧ witness check_c30e87c6a164_35.mode ∈ xs :=
  hit_iff check_c30e87c6a164_35 s xs
example : tests check_c30e87c6a164_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十七条（节选）　市政管理部门应当根据市政设施的养护、维修技术规范，履行管理职能，并遵守下列规定：（一）负责对市政设施定期巡视检查，发现损坏及时组织维修，尽快恢复使用；（二）施工现场应当设置明显标志和采取安全措施；（三）施工应当避开交通高峰期，确保行人和车辆安全通行。
逐项履行和适用性核对
-/
def check_bf2c6b460b4e_17 : Rule :=
  ⟨"市政管理部门应当根据市政设施的养护、维修技术规范，履行管理职能，并遵守下列规定：", .joint, "负责对市政设施定期巡视检查，发现损坏及时组织维修，尽快恢复使用", "施工现场应当设置明显标志和采取安全措施", ["施工应当避开交通高峰期，确保行人和车辆安全通行"]⟩
theorem rule_bf2c6b460b4e_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bf2c6b460b4e_17 s xs = hit check_bf2c6b460b4e_17.mode ↔
      s = .yes ∧ xs.length = count check_bf2c6b460b4e_17 ∧ witness check_bf2c6b460b4e_17.mode ∈ xs :=
  hit_iff check_bf2c6b460b4e_17 s xs
example : tests check_bf2c6b460b4e_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二十三条（节选）　燃气燃烧器具安装、维修单位应当符合国家有关规定，并具备下列条件：（一）有固定的营业场所；（二）有相应的检测设备和安装工具；（三）有合格的安装维修人员；（四）有质量和安全管理制度。
逐项履行和适用性核对
-/
def check_4025f028eb97_23 : Rule :=
  ⟨"燃气燃烧器具安装、维修单位应当符合国家有关规定，并具备下列条件：", .joint, "有固定的营业场所", "有相应的检测设备和安装工具", ["有合格的安装维修人员",
   "有质量和安全管理制度"]⟩
theorem rule_4025f028eb97_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4025f028eb97_23 s xs = hit check_4025f028eb97_23.mode ↔
      s = .yes ∧ xs.length = count check_4025f028eb97_23 ∧ witness check_4025f028eb97_23.mode ∈ xs :=
  hit_iff check_4025f028eb97_23 s xs
example : tests check_4025f028eb97_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十六条（节选）　生活垃圾应当逐步推行定时定点分类投放，并遵守下列规定：（一）有害垃圾交给回收单位或者投放至有害垃圾收集容器；（二）厨余垃圾和其他垃圾投放至规定的收集容器；（三）可回收物出售给再生资源回收经营者，或者投放至可回收物收集容器、回收站点。
逐项履行和适用性核对
-/
def check_e29b95f24a95_16 : Rule :=
  ⟨"生活垃圾应当逐步推行定时定点分类投放，并遵守下列规定：", .joint, "有害垃圾交给回收单位或者投放至有害垃圾收集容器", "厨余垃圾和其他垃圾投放至规定的收集容器", ["可回收物出售给再生资源回收经营者，或者投放至可回收物收集容器、回收站点"]⟩
theorem rule_e29b95f24a95_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e29b95f24a95_16 s xs = hit check_e29b95f24a95_16.mode ↔
      s = .yes ∧ xs.length = count check_e29b95f24a95_16 ∧ witness check_e29b95f24a95_16.mode ∈ xs :=
  hit_iff check_e29b95f24a95_16 s xs
example : tests check_e29b95f24a95_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
