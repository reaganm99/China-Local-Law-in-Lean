import Std

/- 《景德镇市立法条例》
景德镇市人民代表大会 · 国家库快照版本 4028abcc6127779301612813a9f6543e
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市立法条例»

/- 原文
第十条　向市人民代表大会及其常务委员会提出法规案，应当同时提交法规草案文本及其说明，并提供必要的参阅资料。修改法规的，还应当提交修改前后的对照文本。法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况。
2.  市人民代表大会立法程序
-/

/- 向市人民代表大会或其常务委员会提出法规案的随附材料。草案、说明和必要参阅资料均须提供，修改案还须提交修改前后对照文本。 -/
def filingMaterialsComplete (amending draft explanation references comparison : Bool) : Bool :=
  draft && explanation && references && (!amending || comparison)

theorem amendment_needs_comparison (draft explanation references : Bool) :
    filingMaterialsComplete true draft explanation references false = false := by
  cases draft <;> cases explanation <;> cases references <;> decide

example : filingMaterialsComplete false true true true false = true := by decide
example : filingMaterialsComplete true true true true false = false := by decide

/- 原文
第四十五条　常务委员会法制工作机构应当对法规的解释要求进行审查，认为有必要作出解释的，应当拟订法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
-/

/- 法规解释要求经审查后的草案和议程决定。法制工作机构审查后认为有必要作出解释的，应拟订草案，并由主任会议决定列入议程。 -/
def interpretationStepsComplete (needed draft agendaDecision : Bool) : Bool :=
  !needed || (draft && agendaDecision)

theorem necessary_interpretation_needs_draft (agendaDecision : Bool) :
    interpretationStepsComplete true false agendaDecision = false := by
  cases agendaDecision <;> decide

example : interpretationStepsComplete true true true = true := by decide
example : interpretationStepsComplete true true false = false := by decide

/- 原文
第五十八条　法规根据内容需要，可以分章、节、条、款、项、目。章、节、条的序号用中文数字依次表述，款不编序号，项的序号用中文数字加括号依次表述，目的序号用阿拉伯数字依次表述。
法规标题的题注应当载明制定机关、通过日期。经过修改的法规，应当依次载明修改机关、修改日期。
6.  附则
-/

/- 法规标题题注中的机关和日期。题注须记载制定机关和通过日期，修改后还须按顺序记载历次修改机关和日期。 -/
def captionComplete (amended adoptingBody adoptionDate orderedRevisionRecord : Bool) : Bool :=
  adoptingBody && adoptionDate && (!amended || orderedRevisionRecord)

theorem amended_caption_needs_revision_record (adoptingBody adoptionDate : Bool) :
    captionComplete true adoptingBody adoptionDate false = false := by
  cases adoptingBody <;> cases adoptionDate <;> decide

example : captionComplete false true true false = true := by decide
example : captionComplete true true true false = false := by decide

end LocalLaw.«江西省».«景德镇市».«景德镇市立法条例»
