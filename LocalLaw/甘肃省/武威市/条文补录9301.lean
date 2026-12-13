import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十四条（节选）　崇尚绿色健康生活，倡导下列行为规范：（一）节约水、电、油、气等资源，优先使用绿色新能源；（二）绿色出行，优先选择步行、自行车和公共交通工具等出行方式；（三）推行分餐制，使用公筷公勺公夹，减少一次性餐具使用；（四）落实光盘行动，提倡适量点餐，鼓励提供半份餐、小份餐等不同规格服务；（五）移风易俗，婚事新办、丧事简办，自觉抵制高额彩礼、大操大办、相互攀比、铺张浪费等不良风气；（六）其他践行绿色健康生活的行为。
按项核对政策支持
-/
def check_1b3c8297760d_14 : Rule :=
  ⟨"崇尚绿色健康生活，倡导下列行为规范：", .support, ["节约水、电、油、气等资源，优先使用绿色新能源", "绿色出行，优先选择步行、自行车和公共交通工具等出行方式", "推行分餐制，使用公筷公勺公夹，减少一次性餐具使用", "落实光盘行动，提倡适量点餐，鼓励提供半份餐、小份餐等不同规格服务", "移风易俗，婚事新办、丧事简办，自觉抵制高额彩礼、大操大办、相互攀比、铺张浪费等不良风气", "其他践行绿色健康生活的行为"]⟩
theorem rule_1b3c8297760d_14 (i : Nat) (e : Evidence) :
    review check_1b3c8297760d_14 i e = positive check_1b3c8297760d_14.mode ↔
    e.scope check_1b3c8297760d_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b3c8297760d_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b3c8297760d_14 i e
example : tests check_1b3c8297760d_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十五条（节选）　注重家庭、家教、家风，倡导下列行为规范：（一）家庭成员互敬互爱，自觉履行抚养、赡养和扶养义务；（二）夫妻和睦，相互尊重，勤俭持家；（三）尊敬长辈，经常关心、看望、照料老人；（四）关爱未成年人身心健康，从小培养文明行为习惯；（五）其他维护家庭和谐的行为。
按项核对政策支持
-/
def check_1b3c8297760d_15 : Rule :=
  ⟨"注重家庭、家教、家风，倡导下列行为规范：", .support, ["家庭成员互敬互爱，自觉履行抚养、赡养和扶养义务", "夫妻和睦，相互尊重，勤俭持家", "尊敬长辈，经常关心、看望、照料老人", "关爱未成年人身心健康，从小培养文明行为习惯", "其他维护家庭和谐的行为"]⟩
theorem rule_1b3c8297760d_15 (i : Nat) (e : Evidence) :
    review check_1b3c8297760d_15 i e = positive check_1b3c8297760d_15.mode ↔
    e.scope check_1b3c8297760d_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b3c8297760d_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b3c8297760d_15 i e
example : tests check_1b3c8297760d_15 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第十三条（节选）　禁止拼装电动车，不得对出厂后的电动车实施下列改装、加装行为：（一）改装、加装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置；（二）改装、加装灯光、车篷、车厢、座位或者挡风、遮阳（雨）、高分贝音响等妨碍安全驾驶的装置；（三）拆除或者改动限速装置、车速提示音装置；（四）其他妨碍电动车安全行驶的改装、加装行为。
按项核对明列禁止
-/
def check_c4522fdc9e03_13 : Rule :=
  ⟨"禁止拼装电动车，不得对出厂后的电动车实施下列改装、加装行为：", .ban, ["改装、加装电动机和蓄电池等动力装置，或者更换不符合国家标准的电动机和蓄电池等动力装置", "改装、加装灯光、车篷、车厢、座位或者挡风、遮阳（雨）、高分贝音响等妨碍安全驾驶的装置", "拆除或者改动限速装置、车速提示音装置", "其他妨碍电动车安全行驶的改装、加装行为"]⟩
theorem rule_c4522fdc9e03_13 (i : Nat) (e : Evidence) :
    review check_c4522fdc9e03_13 i e = positive check_c4522fdc9e03_13.mode ↔
    e.scope check_c4522fdc9e03_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4522fdc9e03_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4522fdc9e03_13 i e
example : tests check_c4522fdc9e03_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
