import Std

/- 《烟台市制定地方性法规条例》
烟台市人民代表大会 · 索引公布日 2016-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市制定地方性法规条例»

/- 原文
第四十四条　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。修改地方性法规的，还应当提交修改前后的对照文本。地方性法规草案的说明应当包括制定或修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况。
-/

/- 提案材料。提交草案、说明和必要参阅资料，修改法规时另需对照文本 -/
def filingComplete (draft explanation references amendment comparison : Bool) : Bool :=
  draft && explanation && references && (!amendment || comparison)

theorem amendmentMissingComparison : filingComplete true true true true false = false := rfl

example : filingComplete true true true true true = true := rfl
example : filingComplete true false true false false = false := rfl

/- 原文
第四十六条　向市人民代表大会常务委员会提出地方性法规案，应当于常务委员会会议举行的一个月前提出。如不能按期提出，需写出报告，向主任会议说明情况。
-/

/- 向市人大常委会提出法规案。以会议一个月前为期限，不能按期提出时须以书面报告向主任会议说明情况 -/
def meetsFilingProcedure (onTime writtenReport explainedToDirectors : Bool) : Bool :=
  onTime || (writtenReport && explainedToDirectors)

theorem lateFilingNeedsExplanation (writtenReport : Bool) :
    meetsFilingProcedure false writtenReport false = false := by
  cases writtenReport <;> rfl

example : meetsFilingProcedure false true true = true := rfl
example : meetsFilingProcedure false false true = false := rfl

end LocalLaw.«山东省».«烟台市».«烟台市制定地方性法规条例»


/- 《烟台市制定地方性法规条例》
烟台市人民代表大会 · 索引公布日 2016-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市制定地方性法规条例».Extra55

/- 原文
第五十五条　地方性法规的修改和废止程序，适用本条例第三章、第四章的有关规定。
-/

/- 地方性法规修改和废止的程序依据。地方性法规修改、废止均适用本条例第三章、第四章的有关规定 -/
inductive LegislativeProcedure where
  | amendment
  | repeal
  | other

def art55RefersToChapter (procedure : LegislativeProcedure) (chapter : Nat) : Bool :=
  match procedure with
  | .amendment | .repeal => chapter == 3 || chapter == 4
  | .other => false

theorem amendmentAndRepealReferToBothChapters (chapter : Nat) :
    (art55RefersToChapter .amendment chapter = true ∧
      art55RefersToChapter .repeal chapter = true) ↔ chapter = 3 ∨ chapter = 4 := by
  simp [art55RefersToChapter]

example : art55RefersToChapter .amendment 3 = true := by decide
example : art55RefersToChapter .repeal 4 = true := by decide
example : art55RefersToChapter .repeal 2 = false := by decide
example : art55RefersToChapter .other 3 = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市制定地方性法规条例».Extra55
