import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第十九条（节选）　违反本条例第十五条规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的，由广播电视、网信等主管部门按照各自职责责令改正，
责令改正事项核对
-/
def check_5ecfb808a05d_19 : Rule :=
  ⟨"违反本条例第十五条规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的", "广播电视、网信等主管部门按照各自职责", "改正", .unspecified⟩
theorem rule_5ecfb808a05d_19 (e : Evidence) :
    review check_5ecfb808a05d_19 e = .matched ↔ confirmed check_5ecfb808a05d_19 e :=
  matched_iff check_5ecfb808a05d_19 e
example : tests check_5ecfb808a05d_19 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第二十三条（节选）　违反本条例第二十一条第二款规定的，由县级人民政府相关部门责令停止违法行为，
责令停止事项核对
-/
def check_6ef9ae6f3ce0_23 : Rule :=
  ⟨"违反本条例第二十一条第二款规定的", "县级人民政府相关部门", "停止违法行为", .unspecified⟩
theorem rule_6ef9ae6f3ce0_23 (e : Evidence) :
    review check_6ef9ae6f3ce0_23 e = .matched ↔ confirmed check_6ef9ae6f3ce0_23 e :=
  matched_iff check_6ef9ae6f3ce0_23 e
example : tests check_6ef9ae6f3ce0_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
