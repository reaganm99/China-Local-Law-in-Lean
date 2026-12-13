import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二十七条（节选）　在风景名胜区内进行下列活动，应当经管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）因施工等需要搭建临时性建（构）筑物、设施或者临时堆放物料，开挖或者临时占用绿地；（二）设置雕像或者塑造塑像，恢复或者新增摩崖石刻、碑碣；（三）利用文物、景物、景点拍摄商业影视作品；（四）设置、张贴商业广告；（五）举办体育赛事、大型游乐等活动；（六）改变水资源、水环境自然状态的活动；（七）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_1477b432ceba_27 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["因施工等需要搭建临时性建（构）筑物、设施或者临时堆放物料，开挖或者临时占用绿地", "设置雕像或者塑造塑像，恢复或者新增摩崖石刻、碑碣", "利用文物、景物、景点拍摄商业影视作品", "设置、张贴商业广告", "举办体育赛事、大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_1477b432ceba_27 (i : Nat) (e : Evidence) :
    review check_1477b432ceba_27 i e = positive check_1477b432ceba_27.mode ↔
    e.scope check_1477b432ceba_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1477b432ceba_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1477b432ceba_27 i e
example : tests check_1477b432ceba_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第二十一条（节选）　在风景区内进行下列活动，应当经风景区管理机构同意后，依照有关法律、法规的规定办理审批手续：（一）设置大型户外广告；（二）商业活动；（三）大型文化、体育活动；（四）其他可能影响生态和景观的活动。
按项核对办理要求
-/
def check_fd76dc0af5b4_21 : Rule :=
  ⟨"在风景区内进行下列活动，应当经风景区管理机构同意后，依照有关法律、法规的规定办理审批手续：", .duty, ["设置大型户外广告", "商业活动", "大型文化、体育活动", "其他可能影响生态和景观的活动"]⟩
theorem rule_fd76dc0af5b4_21 (i : Nat) (e : Evidence) :
    review check_fd76dc0af5b4_21 i e = positive check_fd76dc0af5b4_21.mode ↔
    e.scope check_fd76dc0af5b4_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd76dc0af5b4_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd76dc0af5b4_21 i e
example : tests check_fd76dc0af5b4_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
