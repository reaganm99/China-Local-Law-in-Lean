import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十一条（节选）　科技成果转化基金和风险基金的设立及其资金使用，依照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_62a7c8aac3fc_41 : Rule :=
  ⟨"科技成果转化基金和风险基金的设立及其资金使用，", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_62a7c8aac3fc_41 (e : Evidence) :
    documented check_62a7c8aac3fc_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_62a7c8aac3fc_41.matter = .yes ∧
      e.identified check_62a7c8aac3fc_41.basis = .yes ∧ e.fits check_62a7c8aac3fc_41.matter check_62a7c8aac3fc_41.basis = .yes ∧
      condition check_62a7c8aac3fc_41.mode e = true ∧ e.performed check_62a7c8aac3fc_41.basis check_62a7c8aac3fc_41.action = .yes :=
  documented_iff check_62a7c8aac3fc_41 e
example : tests check_62a7c8aac3fc_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第四十六条（节选）　互联网和通信企业依照法律法规和国家有关规定落实安全管理技术措施，阻断违法信息发布、搜索、传播渠道，阻止互联网和电信用户发布和传播虚假、有害信息。
转引依据与办理记录
-/
def check_80f33d97f99c_46 : Rule :=
  ⟨"互联网和通信企业", "法律法规和国家有关规定", "落实安全管理技术措施，阻断违法信息发布、搜索、传播渠道，阻止互联网和电信用户发布和传播虚假、有害信息", .direct⟩
theorem rule_80f33d97f99c_46 (e : Evidence) :
    documented check_80f33d97f99c_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_80f33d97f99c_46.matter = .yes ∧
      e.identified check_80f33d97f99c_46.basis = .yes ∧ e.fits check_80f33d97f99c_46.matter check_80f33d97f99c_46.basis = .yes ∧
      condition check_80f33d97f99c_46.mode e = true ∧ e.performed check_80f33d97f99c_46.basis check_80f33d97f99c_46.action = .yes :=
  documented_iff check_80f33d97f99c_46 e
example : tests check_80f33d97f99c_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
