import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十七条（节选）　除法律、行政法规或者国务院规定以及本条例规定的以外，不得设立对自贸试验区企业的考核、检查和评比项目。
禁止事项明示除外核对
-/
def check_655c23a0381a_47 : Rule :=
  ⟨"", .ban, "设立对自贸试验区企业的考核、检查和评比项目", "法律、行政法规或者国务院规定以及本条例规定的"⟩
theorem rule_655c23a0381a_47 (e : Evidence) :
    (review check_655c23a0381a_47 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_655c23a0381a_47.exception = .yes) ∧
    (review check_655c23a0381a_47 e = ordinary check_655c23a0381a_47.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_655c23a0381a_47.exception = .no ∧ e.happened check_655c23a0381a_47.action = .yes) :=
  ⟨exception_iff check_655c23a0381a_47 e, main_iff check_655c23a0381a_47 e⟩
example : tests check_655c23a0381a_47 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十四条（节选）　除法律、行政法规规定外，任何施工单位、个人不得为未取得取水申请批准文件的单位和个人开凿取水井。
禁止事项明示除外核对
-/
def check_68cbbe0d7045_24 : Rule :=
  ⟨"任何施工单位、个人", .ban, "为未取得取水申请批准文件的单位和个人开凿取水井", "法律、行政法规规定"⟩
theorem rule_68cbbe0d7045_24 (e : Evidence) :
    (review check_68cbbe0d7045_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_68cbbe0d7045_24.exception = .yes) ∧
    (review check_68cbbe0d7045_24 e = ordinary check_68cbbe0d7045_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_68cbbe0d7045_24.exception = .no ∧ e.happened check_68cbbe0d7045_24.action = .yes) :=
  ⟨exception_iff check_68cbbe0d7045_24 e, main_iff check_68cbbe0d7045_24 e⟩
example : tests check_68cbbe0d7045_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
