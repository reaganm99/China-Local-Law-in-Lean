import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第七条（节选）　尚未列入调研项目，但属于改革发展急需、社会关注度高，且具备立法条件的个别项目，也可以按照规定列为审议项目或者审议预备项目。
可选办理依据核对
-/
def check_ff1c158752a9_7 : Rule :=
  ⟨"尚未列入调研项目，但属于改革发展急需、社会关注度高，且具备立法条件的个别项目，也可以", true, "按照规定", "列为审议项目或者审议预备项目", .rules, false⟩
theorem rule_ff1c158752a9_7 (e : Evidence) :
    review check_ff1c158752a9_7 e = .met ↔ observed check_ff1c158752a9_7 e :=
  met_iff check_ff1c158752a9_7 e
example : tests check_ff1c158752a9_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十三条（节选）　因保障居民基本生活、完善城市功能等需要，在城市更新中按照规划配建市政基础设施、公共服务设施、公共安全设施，其新增建筑面积可以按照规定不受规划容积率等指标的制约。
可选办理依据核对
-/
def check_f29068d5e79f_43 : Rule :=
  ⟨"因保障居民基本生活、完善城市功能等需要，在城市更新中按照规划配建市政基础设施、公共服务设施、公共安全设施，其新增建筑面积可以", true, "按照规定", "不受规划容积率等指标的制约", .rules, false⟩
theorem rule_f29068d5e79f_43 (e : Evidence) :
    review check_f29068d5e79f_43 e = .met ↔ observed check_f29068d5e79f_43 e :=
  met_iff check_f29068d5e79f_43 e
example : tests check_f29068d5e79f_43 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
