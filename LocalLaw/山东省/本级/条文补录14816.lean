import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第七十二条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，尚可采取改正措施消除对规划实施的影响的，由城乡规划主管部门责令停止建设，
责令停止事项核对
-/
def check_7633544400d9_72 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，尚可采取改正措施消除对规划实施的影响的", "城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_7633544400d9_72 (e : Evidence) :
    review check_7633544400d9_72 e = .matched ↔ confirmed check_7633544400d9_72 e :=
  matched_iff check_7633544400d9_72 e
example : tests check_7633544400d9_72 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十九条（节选）　依法必须进行公开招标的项目，未发布招标公告即开始招标，或者未在指定媒介发布招标公告，或者在招标公告中以不合理的条件限制或排斥潜在招标人的，由有关行政监督部门责令改正，
责令改正事项核对
-/
def check_6abcebca8cd5_49 : Rule :=
  ⟨"依法必须进行公开招标的项目，未发布招标公告即开始招标，或者未在指定媒介发布招标公告，或者在招标公告中以不合理的条件限制或排斥潜在招标人的", "有关行政监督部门", "改正", .unspecified⟩
theorem rule_6abcebca8cd5_49 (e : Evidence) :
    review check_6abcebca8cd5_49 e = .matched ↔ confirmed check_6abcebca8cd5_49 e :=
  matched_iff check_6abcebca8cd5_49 e
example : tests check_6abcebca8cd5_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
