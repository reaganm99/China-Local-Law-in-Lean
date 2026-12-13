import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第十六条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ff2f8f34ec24_16 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ff2f8f34ec24_16 (e : Evidence) :
    review check_ff2f8f34ec24_16 e = branch check_ff2f8f34ec24_16 ↔ matched check_ff2f8f34ec24_16 e :=
  branch_iff check_ff2f8f34ec24_16 e
example : tests check_ff2f8f34ec24_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第二十六条（节选）　区域评估结果应当向社会公开，由区域内市场主体免费共享，不再对市场主体提出单独评估要求，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_b99e924cb398_26 : Rule :=
  ⟨"区域评估结果应当向社会公开，由区域内市场主体免费共享，不再对市场主体提出单独评估要求，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_b99e924cb398_26 (e : Evidence) :
    review check_b99e924cb398_26 e = branch check_b99e924cb398_26 ↔ matched check_b99e924cb398_26 e :=
  branch_iff check_b99e924cb398_26 e
example : tests check_b99e924cb398_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十四条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0ae5cfdd4786_14 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0ae5cfdd4786_14 (e : Evidence) :
    review check_0ae5cfdd4786_14 e = branch check_0ae5cfdd4786_14 ↔ matched check_0ae5cfdd4786_14 e :=
  branch_iff check_0ae5cfdd4786_14 e
example : tests check_0ae5cfdd4786_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十六条（节选）　直接从湖泊、河流、水库、渠道或者地下取水的单位和个人，应当按照国家取水许可制度和水资源有偿使用制度的规定，向水行政主管部门申请领取取水许可证，并缴纳水资源费，取得取水权，法律法规另有规定的除外。
另有规定例外核对
-/
def check_c6737056e579_16 : Rule :=
  ⟨"直接从湖泊、河流、水库、渠道或者地下取水的单位和个人，应当按照国家取水许可制度和水资源有偿使用制度的规定，向水行政主管部门申请领取取水许可证，并缴纳水资源费，取得取水权，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_c6737056e579_16 (e : Evidence) :
    review check_c6737056e579_16 e = branch check_c6737056e579_16 ↔ matched check_c6737056e579_16 e :=
  branch_iff check_c6737056e579_16 e
example : tests check_c6737056e579_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
