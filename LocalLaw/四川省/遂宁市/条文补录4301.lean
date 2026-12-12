import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第三十五条（节选）　城市管理综合行政执法部门可以对已经建成的违法建（构）筑物采取下列措施：（一）书面责令限期改正；（二）逾期不改正的，可以依法查封；（三）合法建（构）筑物附有违法建（构）筑物的，书面函告不动产登记机构；（四）在违法建（构）筑物所在地公示违法建设基本信息。
逐项权限核对
-/
def check_7a4e2b8569ae_35 : Rule := ⟨.option, "城市管理综合行政执法部门可以对已经建成的违法建（构）筑物采取下列措施：", ["书面责令限期改正", "逾期不改正的，可以依法查封", "合法建（构）筑物附有违法建（构）筑物的，书面函告不动产登记机构", "在违法建（构）筑物所在地公示违法建设基本信息"]⟩
theorem rule_7a4e2b8569ae_35 (e : Evidence) (k : Nat) (s : String) (h : check_7a4e2b8569ae_35.items[k]? = some s) :
    (review check_7a4e2b8569ae_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7a4e2b8569ae_35 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_7a4e2b8569ae_35 e k s h, applicable check_7a4e2b8569ae_35 e k s h⟩
example : probes check_7a4e2b8569ae_35 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十七条（节选）　施工单位重点承担下列海绵城市建设工程质量责任：（一）严格按图施工，不得擅自去除、降低或者削减相关海绵城市设施的具体功能、标准和内容；（二）确保工程所需建筑材料、建筑构配件和设备采购质量，并按程序进行检验和抽样送检；（三）做好海绵城市设施中隐蔽工程的质量检查和记录，并在工程隐蔽前通知工程质量检测单位进行检测。
逐项分工核对
-/
def check_e854c666f069_17 : Rule := ⟨.responsibility, "施工单位重点承担下列海绵城市建设工程质量责任：", ["严格按图施工，不得擅自去除、降低或者削减相关海绵城市设施的具体功能、标准和内容", "确保工程所需建筑材料、建筑构配件和设备采购质量，并按程序进行检验和抽样送检", "做好海绵城市设施中隐蔽工程的质量检查和记录，并在工程隐蔽前通知工程质量检测单位进行检测"]⟩
theorem rule_e854c666f069_17 (e : Evidence) (k : Nat) (s : String) (h : check_e854c666f069_17.items[k]? = some s) :
    (review check_e854c666f069_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e854c666f069_17 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_e854c666f069_17 e k s h, applicable check_e854c666f069_17 e k s h⟩
example : probes check_e854c666f069_17 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十八条（节选）　监理单位重点承担下列海绵城市建设工程质量责任：（一）对海绵城市设施中的隐蔽工程，应当保障旁站、平行检验、巡视频率等监理力度，确保按图施工；（二）加强对工程原材料的见证取样检测，保证进场原材料先检后用，检测不合格的原材料必须进行退场处理；（三）对施工过程中出现的质量缺陷和质量隐患，应当及时向建设单位报告，有权要求整改或者停工整改。
逐项分工核对
-/
def check_e854c666f069_18 : Rule := ⟨.responsibility, "监理单位重点承担下列海绵城市建设工程质量责任：", ["对海绵城市设施中的隐蔽工程，应当保障旁站、平行检验、巡视频率等监理力度，确保按图施工", "加强对工程原材料的见证取样检测，保证进场原材料先检后用，检测不合格的原材料必须进行退场处理", "对施工过程中出现的质量缺陷和质量隐患，应当及时向建设单位报告，有权要求整改或者停工整改"]⟩
theorem rule_e854c666f069_18 (e : Evidence) (k : Nat) (s : String) (h : check_e854c666f069_18.items[k]? = some s) :
    (review check_e854c666f069_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e854c666f069_18 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_e854c666f069_18 e k s h, applicable check_e854c666f069_18 e k s h⟩
example : probes check_e854c666f069_18 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
