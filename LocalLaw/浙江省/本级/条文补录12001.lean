import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第三条（节选）　省人大常委会设立代表与选举任免工作委员会。
委员会的设立记录
-/
def check_17a953c60732_3 : Rule :=
  ⟨"省人大常委会", "代表与选举任免工作委员会", .committee, false⟩
theorem rule_17a953c60732_3 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_17a953c60732_3 e ↔ e.authority "省人大常委会" = .yes ∧ e.sameTarget "代表与选举任免工作委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_17a953c60732_3, recorded, h]
example : tests check_17a953c60732_3 =
    [true, false, false, false, true, true, false, true, false] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第二十条（节选）　省人民政府设立科技创新类产业基金，主要用于引导社会力量和设区的市、县（市、区）人民政府加大科技成果转化投入。
基金或专项资金的设立记录
-/
def check_5ba7229fe39b_20 : Rule :=
  ⟨"省人民政府", "科技创新类产业基金", .fund, false⟩
theorem rule_5ba7229fe39b_20 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_5ba7229fe39b_20 e ↔ e.authority "省人民政府" = .yes ∧ e.sameTarget "科技创新类产业基金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_5ba7229fe39b_20, recorded, h]
example : tests check_5ba7229fe39b_20 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
