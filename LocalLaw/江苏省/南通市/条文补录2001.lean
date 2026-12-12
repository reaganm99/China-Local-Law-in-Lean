import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第五条（节选）　住房和城乡建设主管部门应当依法履行下列消防工作职责：（一）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；（二）参与建设工程火灾事故调查处理；（三）监督和指导建设、设计、施工、工程监理、消防审验技术服务等单位履行消防设计、消防验收、施工质量等责任，依法处理不按照消防设计文件和国家工程建设消防技术标准施工、降低消防施工质量等违法行为；（四）法律、法规、规章规定的其他消防工作职责。
清单义务适用
-/
def check_499aab650e6e_5 : Rule := ⟨.duty, "住房和城乡建设主管部门应当依法履行下列消防工作职责：", ["对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查", "参与建设工程火灾事故调查处理", "监督和指导建设、设计、施工、工程监理、消防审验技术服务等单位履行消防设计、消防验收、施工质量等责任，依法处理不按照消防设计文件和国家工程建设消防技术标准施工、降低消防施工质量等违法行为", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_499aab650e6e_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_499aab650e6e_5.items[k]? = some s) (a : eligible e s) :
    review check_499aab650e6e_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_499aab650e6e_5 e k s h a
example : tests check_499aab650e6e_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十条（节选）　消防安全重点单位除履行法律、法规和本条例第九条规定的职责外，还应当履行下列消防安全职责：（一）确定消防安全管理人，并将消防安全责任人和消防安全管理人名单报消防救援部门；（二）根据规定建设和管理微型消防站，积极参与消防安全区域联防联控，提高自防自救能力；（三）每年对本单位进行消防安全评估。
清单义务适用
-/
def check_499aab650e6e_10 : Rule := ⟨.duty, "消防安全重点单位除履行法律、法规和本条例第九条规定的职责外，还应当履行下列消防安全职责：", ["确定消防安全管理人，并将消防安全责任人和消防安全管理人名单报消防救援部门", "根据规定建设和管理微型消防站，积极参与消防安全区域联防联控，提高自防自救能力", "每年对本单位进行消防安全评估"]⟩
theorem rule_499aab650e6e_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_499aab650e6e_10.items[k]? = some s) (a : eligible e s) :
    review check_499aab650e6e_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_499aab650e6e_10 e k s h a
example : tests check_499aab650e6e_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
