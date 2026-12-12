import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十七条（节选）　分期建设、分期投产使用的生产建设项目，其相应的水土保持设施应当按规定标准分期验收。
明示办理依据核对
-/
def check_15edd20c3e19_17 : Rule :=
  ⟨"分期建设、分期投产使用的生产建设项目，其相应的水土保持设施应当", false, "按规定标准", "分期验收", .standard, false⟩
theorem rule_15edd20c3e19_17 (e : Evidence) :
    review check_15edd20c3e19_17 e = .met ↔ observed check_15edd20c3e19_17 e :=
  met_iff check_15edd20c3e19_17 e
example : tests check_15edd20c3e19_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第九条（节选）　网络信息内容服务平台和用户发布利用人工智能技术生成、合成的文本、图片、音频、视频、虚拟场景等信息，应当按照有关规定添加人工智能生成合成内容标识。
明示办理依据核对
-/
def check_fd355c1b82ca_9 : Rule :=
  ⟨"网络信息内容服务平台和用户发布利用人工智能技术生成、合成的文本、图片、音频、视频、虚拟场景等信息，应当", false, "按照有关规定", "添加人工智能生成合成内容标识", .rules, false⟩
theorem rule_fd355c1b82ca_9 (e : Evidence) :
    review check_fd355c1b82ca_9 e = .met ↔ observed check_fd355c1b82ca_9 e :=
  met_iff check_fd355c1b82ca_9 e
example : tests check_fd355c1b82ca_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
