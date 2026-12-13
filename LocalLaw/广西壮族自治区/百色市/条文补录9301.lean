import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第九条（节选）　市容和环境卫生管理责任人应当制定责任区市容和环境卫生责任制度并遵守下列规定：（一）保持责任区内市容和环境卫生整洁、有序，无乱停车、设摊、搭建、张贴、涂写、喷绘、刻画、吊挂、堆放等情形；（二）按照规定设置市容和环境卫生设施，并保持其完好；（三）对责任区内违反市容和环境卫生管理规定的行为，应当劝阻、制止，劝阻、制止无效的，及时报告市容环境卫生行政主管部门以及有关职能部门依法处理；（四）法律、法规关于市容和环境卫生的其他规定。
按项核对办理要求
-/
def check_5e148edcf900_9 : Rule :=
  ⟨"市容和环境卫生管理责任人应当制定责任区市容和环境卫生责任制度并遵守下列规定：", .duty, ["保持责任区内市容和环境卫生整洁、有序，无乱停车、设摊、搭建、张贴、涂写、喷绘、刻画、吊挂、堆放等情形", "按照规定设置市容和环境卫生设施，并保持其完好", "对责任区内违反市容和环境卫生管理规定的行为，应当劝阻、制止，劝阻、制止无效的，及时报告市容环境卫生行政主管部门以及有关职能部门依法处理", "法律、法规关于市容和环境卫生的其他规定"]⟩
theorem rule_5e148edcf900_9 (i : Nat) (e : Evidence) :
    review check_5e148edcf900_9 i e = positive check_5e148edcf900_9.mode ↔
    e.scope check_5e148edcf900_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5e148edcf900_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5e148edcf900_9 i e
example : tests check_5e148edcf900_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第二十二条（节选）　遗址土地使用人按照下列规定确定：（一）旧石器时代遗址所依存土地为国有的，其使用权人或者管理人为遗址土地使用人；（二）旧石器时代遗址所依存土地为农民集体所有的，该集体经济组织为遗址土地使用人；（三）旧石器时代遗址所依存土地为承包经营的，其承包经营人为遗址土地使用人；（四）旧石器时代遗址所依存土地权属不明的，在确定权属之前，由县（市、区）文物行政主管部门履行保护职责。
按项核对办理规定
-/
def check_751e73347d25_22 : Rule :=
  ⟨"遗址土地使用人按照下列规定确定：", .standard, ["旧石器时代遗址所依存土地为国有的，其使用权人或者管理人为遗址土地使用人", "旧石器时代遗址所依存土地为农民集体所有的，该集体经济组织为遗址土地使用人", "旧石器时代遗址所依存土地为承包经营的，其承包经营人为遗址土地使用人", "旧石器时代遗址所依存土地权属不明的，在确定权属之前，由县（市、区）文物行政主管部门履行保护职责"]⟩
theorem rule_751e73347d25_22 (i : Nat) (e : Evidence) :
    review check_751e73347d25_22 i e = positive check_751e73347d25_22.mode ↔
    e.scope check_751e73347d25_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751e73347d25_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751e73347d25_22 i e
example : tests check_751e73347d25_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十五条（节选）　海绵城市设施运行维护主体应当按照下列规定确定：（一）政府投资建设的市政道路与广场、公园绿地、排水等项目的海绵城市设施，由相关主管部门或者其委托的主体负责运行维护；（二）社会资本投资建设项目的海绵城市设施，由项目所有权人或者其委托的主体负责运行维护；（三）通过政府和社会资本合作新机制等模式建设的海绵城市设施，按照合同约定确定运行维护主体。
按项核对办理要求
-/
def check_0201aaa4c06d_15 : Rule :=
  ⟨"海绵城市设施运行维护主体应当按照下列规定确定：", .duty, ["政府投资建设的市政道路与广场、公园绿地、排水等项目的海绵城市设施，由相关主管部门或者其委托的主体负责运行维护", "社会资本投资建设项目的海绵城市设施，由项目所有权人或者其委托的主体负责运行维护", "通过政府和社会资本合作新机制等模式建设的海绵城市设施，按照合同约定确定运行维护主体"]⟩
theorem rule_0201aaa4c06d_15 (i : Nat) (e : Evidence) :
    review check_0201aaa4c06d_15 i e = positive check_0201aaa4c06d_15.mode ↔
    e.scope check_0201aaa4c06d_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0201aaa4c06d_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0201aaa4c06d_15 i e
example : tests check_0201aaa4c06d_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第十条（节选）　市人民政府和右江区、凌云县人民政府可以通过下列途径筹集水库水质保护经费：（一）各级人民政府安排的资金；（二）社会各界捐赠；（三）合理开发利用获得的部分收益；（四）其他途径依法筹集。
按项核对可选方式
-/
def check_1f6e60c8bd0c_10 : Rule :=
  ⟨"市人民政府和右江区、凌云县人民政府可以通过下列途径筹集水库水质保护经费：", .option, ["各级人民政府安排的资金", "社会各界捐赠", "合理开发利用获得的部分收益", "其他途径依法筹集"]⟩
theorem rule_1f6e60c8bd0c_10 (i : Nat) (e : Evidence) :
    review check_1f6e60c8bd0c_10 i e = positive check_1f6e60c8bd0c_10.mode ↔
    e.scope check_1f6e60c8bd0c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f6e60c8bd0c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f6e60c8bd0c_10 i e
example : tests check_1f6e60c8bd0c_10 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
