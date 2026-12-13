import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第十二条（节选）　有负担能力的孙子女、外孙子女，对于子女已经死亡或者子女无力赡养的祖父母、外祖父母，有赡养的义务。
隔代赡养的义务条件
-/
-- 亲属关系包括内外祖孙。祖辈子女是否死亡或无力赡养作为外部事实。
def grandchildDuty_cf0eaed83d48_12 (grandparentRelation ableToSupport childrenDeceased childrenUnable : Bool) : Bool :=
  grandparentRelation && ableToSupport && (childrenDeceased || childrenUnable)
theorem rule_cf0eaed83d48_12 : grandchildDuty_cf0eaed83d48_12 true true false true = true ∧ grandchildDuty_cf0eaed83d48_12 true false false true = false := by decide
example : grandchildDuty_cf0eaed83d48_12 true true false true = true := by decide
example : grandchildDuty_cf0eaed83d48_12 true false false true = false := by decide
example : grandchildDuty_cf0eaed83d48_12 false true false true = false := by decide
example : grandchildDuty_cf0eaed83d48_12 true true false false = false := by decide

end LocalLaw.Supplement
