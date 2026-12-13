import Std

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281aa1cc5ba5
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
-/

namespace LocalLaw.«山西省».«太原市».«太原市人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第四条　下列重大事项应当提请市人民代表大会常务委员会决定：
（一）国民经济和社会发展计划、预算的调整和部分变更，本级决算；
（二）依法治市，科教兴市纲要；
（三）撤销县（市、区）人民代表大会及其常务委员会不适当的决议或决定。
（四）撤销市人民政府不适当的规章、决定和命令；
（五）市人民检察院检察长在重大问题上不同意检察委员会多数人的决定而提请的事项；
（六）授予或撤销地方荣誉称号；
（七）法律、法规规定应当由市人民代表大会常务委员会决定的其他重大事项。
-/

/- 第五项。检察长在重大问题上不同意检察委员会多数决定且已提请的事项，应提请市人大常委会决定。 -/
def prosecutorReferral (major disagreement submitted : Bool) : Bool :=
  major && disagreement && submitted

theorem referralDependsOnDisagreement (disagreement : Bool) :
    prosecutorReferral true disagreement true = disagreement := by
  cases disagreement <;> rfl

example : prosecutorReferral true true true = true := rfl
example : prosecutorReferral true true false = false := rfl

/- 原文
第八条　列入市人民代表大会常务委员会会议议程的重大事项的议案或报告，在常务委员会全体会议上听取提请人的说明后，召开分组会议进行审议；根据需要，也可以召开联组会议或者全体会议进行审议。
列入市人民代表大会常务委员会会议议程的重大事项的议案或报告，在交付表决前，提案人要求撤回的，经常务委员会主任会议同意，在向常务委员会全体会议作出说明后，对该议案或报告的审议即行终止。
列入市人民代表大会常务委员会会议议程的重大事项的议案或报告，在审议中有重大问题需进一步研究的，由常务委员会主任或常务委员会主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出审议报告，由下次或者以后的常务委员会会议进行审议和表决。
-/

/- 第二款。已列入议程的议案或报告在交付表决前经提案人要求撤回、主任会议同意并向全体会议说明后，审议即行终止。 -/
def terminatesOnWithdrawal (onAgenda beforeVote requested approved explained : Bool) : Bool :=
  onAgenda && beforeVote && requested && approved && explained

theorem terminationRequiresExplanation
    (onAgenda beforeVote requested approved : Bool) :
    terminatesOnWithdrawal onAgenda beforeVote requested approved false = false := by
  simp [terminatesOnWithdrawal]

example : terminatesOnWithdrawal true true true true true = true := rfl
example : terminatesOnWithdrawal true false true true true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市人民代表大会常务委员会讨论决定重大事项的规定»
