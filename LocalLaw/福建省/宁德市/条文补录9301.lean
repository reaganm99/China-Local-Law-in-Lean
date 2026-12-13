import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第十三条（节选）　在主要街道和重点区域的经营者应当遵守下列规定，保持门店美观、整洁：（一）店内应当设置垃圾分类收容器，不得向店外清扫、倾倒垃圾、污水、油污等废弃物；（二）不得超出门窗、外墙进行店外经营、作业或者展示商品；（三）不得在店外置放影响市容的物品，不得擅自移动、损毁环境卫生设施。
按项核对办理要求
-/
def check_1afae8ff2aa6_13 : Rule :=
  ⟨"在主要街道和重点区域的经营者应当遵守下列规定，保持门店美观、整洁：", .duty, ["店内应当设置垃圾分类收容器，不得向店外清扫、倾倒垃圾、污水、油污等废弃物", "不得超出门窗、外墙进行店外经营、作业或者展示商品", "不得在店外置放影响市容的物品，不得擅自移动、损毁环境卫生设施"]⟩
theorem rule_1afae8ff2aa6_13 (i : Nat) (e : Evidence) :
    review check_1afae8ff2aa6_13 i e = positive check_1afae8ff2aa6_13.mode ↔
    e.scope check_1afae8ff2aa6_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1afae8ff2aa6_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1afae8ff2aa6_13 i e
example : tests check_1afae8ff2aa6_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第二十五条（节选）　设置人应当对户外广告和招牌进行日常检查和维护保养，保持户外广告和招牌设施的安全、整洁、完好，并且遵守下列规定：（一）户外广告和招牌出现画面污损、褪色、字体残缺或者设施破损等影响市容市貌情形的，应当及时维修、更新；（二）户外广告和招牌配置夜间照明设施的，应当保持照明设施功能完好；（三）设置霓虹灯、电子显示装置等设施的，应当保持画面显示完整，出现断亮、残损的，应当及时维护、更换，并在修复前停止使用。
按项核对办理要求
-/
def check_8469af3207e6_25 : Rule :=
  ⟨"设置人应当对户外广告和招牌进行日常检查和维护保养，保持户外广告和招牌设施的安全、整洁、完好，并且遵守下列规定：", .duty, ["户外广告和招牌出现画面污损、褪色、字体残缺或者设施破损等影响市容市貌情形的，应当及时维修、更新", "户外广告和招牌配置夜间照明设施的，应当保持照明设施功能完好", "设置霓虹灯、电子显示装置等设施的，应当保持画面显示完整，出现断亮、残损的，应当及时维护、更换，并在修复前停止使用"]⟩
theorem rule_8469af3207e6_25 (i : Nat) (e : Evidence) :
    review check_8469af3207e6_25 i e = positive check_8469af3207e6_25.mode ↔
    e.scope check_8469af3207e6_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8469af3207e6_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8469af3207e6_25 i e
example : tests check_8469af3207e6_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十一条（节选）　符合下列条件的木拱廊桥，应当列入保护名录：（一）国务院和省、市、县（市、区）人民政府公布为文物保护单位的木拱廊桥；（二）县（市、区）人民政府或者文化和旅游主管部门公布为文物点的木拱廊桥；（三）采用木拱桥传统营造技艺建造、具有历史文化科学艺术价值、尚未被认定公布为文物的其他木拱廊桥。
按项核对办理要求
-/
def check_1f7454a102f4_11 : Rule :=
  ⟨"符合下列条件的木拱廊桥，应当列入保护名录：", .duty, ["国务院和省、市、县（市、区）人民政府公布为文物保护单位的木拱廊桥", "县（市、区）人民政府或者文化和旅游主管部门公布为文物点的木拱廊桥", "采用木拱桥传统营造技艺建造、具有历史文化科学艺术价值、尚未被认定公布为文物的其他木拱廊桥"]⟩
theorem rule_1f7454a102f4_11 (i : Nat) (e : Evidence) :
    review check_1f7454a102f4_11 i e = positive check_1f7454a102f4_11.mode ↔
    e.scope check_1f7454a102f4_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f7454a102f4_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f7454a102f4_11 i e
example : tests check_1f7454a102f4_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第二十条（节选）　市、县（市、区）人民政府应当采取下列措施，推动木拱廊桥文化传播和木拱桥传统营造技艺传承：（一）支持木拱桥传统营造技艺传承人培养；（二）做好木拱桥传统营造技艺非物质文化遗产代表性传承人的评审、认定工作；（三）开办博物馆、展示馆、传承基地；（四）充分挖掘木拱廊桥文化资源，推动木拱廊桥观光、体验、休闲、研学等多种形式的旅游项目，促进木拱廊桥文旅文创融合发展；（五）传承、传播木拱廊桥文化的其他措施。
按项核对办理要求
-/
def check_1f7454a102f4_20 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取下列措施，推动木拱廊桥文化传播和木拱桥传统营造技艺传承：", .duty, ["支持木拱桥传统营造技艺传承人培养", "做好木拱桥传统营造技艺非物质文化遗产代表性传承人的评审、认定工作", "开办博物馆、展示馆、传承基地", "充分挖掘木拱廊桥文化资源，推动木拱廊桥观光、体验、休闲、研学等多种形式的旅游项目，促进木拱廊桥文旅文创融合发展", "传承、传播木拱廊桥文化的其他措施"]⟩
theorem rule_1f7454a102f4_20 (i : Nat) (e : Evidence) :
    review check_1f7454a102f4_20 i e = positive check_1f7454a102f4_20.mode ↔
    e.scope check_1f7454a102f4_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f7454a102f4_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f7454a102f4_20 i e
example : tests check_1f7454a102f4_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
