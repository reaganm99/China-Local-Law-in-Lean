import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十四条（节选）　下列区域应当划定为限制开发区域：（一）水产种质资源保护区；（二）传统渔场、海水养殖区；（三）未列入严格保护区域的自然岸线所在的海岸带区域；（四）其他自然形态保持基本完整、生态功能与资源价值较好、开发利用程度较低的区域。
按项核对办理要求
-/
def check_329ec2c4b1d8_14 : Rule :=
  ⟨"下列区域应当划定为限制开发区域：", .duty, ["水产种质资源保护区", "传统渔场、海水养殖区", "未列入严格保护区域的自然岸线所在的海岸带区域", "其他自然形态保持基本完整、生态功能与资源价值较好、开发利用程度较低的区域"]⟩
theorem rule_329ec2c4b1d8_14 (i : Nat) (e : Evidence) :
    review check_329ec2c4b1d8_14 i e = positive check_329ec2c4b1d8_14.mode ↔
    e.scope check_329ec2c4b1d8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_329ec2c4b1d8_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_329ec2c4b1d8_14 i e
example : tests check_329ec2c4b1d8_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十二条（节选）　下列场所应当配置公共环境艺术品：（一）建筑面积一万平方米以上的文化、体育等公共建筑；（二）占地面积一万平方米以上的公园和广场；（三）机场、车站、客运码头等交通场站；（四）其他适宜配置公共环境艺术品的场所。
按项核对办理要求
-/
def check_a351da003a05_52 : Rule :=
  ⟨"下列场所应当配置公共环境艺术品：", .duty, ["建筑面积一万平方米以上的文化、体育等公共建筑", "占地面积一万平方米以上的公园和广场", "机场、车站、客运码头等交通场站", "其他适宜配置公共环境艺术品的场所"]⟩
theorem rule_a351da003a05_52 (i : Nat) (e : Evidence) :
    review check_a351da003a05_52 i e = positive check_a351da003a05_52.mode ↔
    e.scope check_a351da003a05_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a351da003a05_52 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a351da003a05_52 i e
example : tests check_a351da003a05_52 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
