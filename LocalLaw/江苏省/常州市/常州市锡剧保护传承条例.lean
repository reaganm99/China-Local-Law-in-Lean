import Std

/- 《常州市锡剧保护传承条例》
常州市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
-/

namespace LocalLaw.«江苏省».«常州市».«常州市锡剧保护传承条例»

/- 原文
第四条　锡剧保护传承对象包括下列具有历史、文学、美学、艺术等价值的锡剧传统文化表现形式以及相关的实物、场所：
（一）锡剧的代表性剧目、剧本、唱腔、音乐、曲谱、传统表演艺术、舞台美术等；
（二）与锡剧相关的化妆技艺和乐器、服装、道具、布景、头面等制作技艺；
（三）与锡剧相关的历史档案、文献资料、影音资料、器具实物；
（四）与锡剧相关的历史场所；
（五）与锡剧相关的传统习俗；
（六）与锡剧相关的其他需要保护传承的对象。
-/

/- 锡剧保护传承对象。对象具有历史、文学、美学、艺术等价值，并须符合所列类别之一，第六项还须有其他保护传承需要 -/
inductive XijuObjectKind where
  | repertoryOrPerformance
  | associatedTechnique
  | associatedRecordsOrObjects
  | historicalSite
  | traditionalCustom
  | otherAssociated

def xijuObjectQualifies (kind : XijuObjectKind) (hasRelevantValue protectionNeeded : Bool) : Bool :=
  hasRelevantValue &&
    match kind with
    | .otherAssociated => protectionNeeded
    | _ => true

theorem otherXijuObjectsRequireProtectionNeed (hasRelevantValue : Bool) :
    xijuObjectQualifies .otherAssociated hasRelevantValue false = false := by
  cases hasRelevantValue <;> rfl

example : xijuObjectQualifies .historicalSite true false = true := rfl
example : xijuObjectQualifies .traditionalCustom false true = false := rfl
example : xijuObjectQualifies .otherAssociated true true = true := rfl

/- 原文
第十一条　市文化旅游主管部门应当建立锡剧保护传承对象清单管理制度，符合本条例第四条规定的锡剧保护传承对象，应当列入清单。
市文化旅游主管部门应当会同有关部门建立锡剧资源调查制度，并定期开展调查。发现具有保护价值的对象，应当及时列入清单。
市文化旅游主管部门应当建立锡剧保护传承对象档案管理制度，运用文字、录音、录像、数字多媒体技术等方式，对锡剧保护传承对象进行真实、系统和全面的记录，建立档案和数据库。除依法应当保密的外，档案和相关数据信息应当公开，便于公众查阅。
-/

/- 资源调查后的清单登记与档案公开。调查发现有保护价值的对象须及时列入清单，档案和相关数据依法应当保密时免于公开义务 -/
def xijuSurveyRecordDuties (valuableSurveyFind legallyConfidential : Bool) : Bool × Bool :=
  (valuableSurveyFind, !legallyConfidential)

theorem confidentialityDoesNotRemoveListingDuty :
    xijuSurveyRecordDuties true true = (true, false) ∧
    xijuSurveyRecordDuties true false = (true, true) := by decide

example : xijuSurveyRecordDuties false true = (false, false) := rfl
example : xijuSurveyRecordDuties false false = (false, true) := rfl

end LocalLaw.«江苏省».«常州市».«常州市锡剧保护传承条例»


/- 《常州市锡剧保护传承条例》
常州市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
-/

namespace LocalLaw.«江苏省».«常州市».«常州市锡剧保护传承条例».Extra25

/- 原文
第二十五条　本市加强与无锡等锡剧流行城市的交流协作，开展锡剧保护传承区域合作，协同举办锡剧艺术展演，协作开展锡剧剧目创作、编排和人才培养等。
-/

/- 全文。与锡剧流行城市开展区域协作，涵盖艺术展演、创作、编排及人才培养。 -/
def coveredOperaCollaboration25 (operaCity performance creation arrangement training : Bool) : Bool := operaCity && (performance || creation || arrangement || training)
theorem coveredOperaCollaboration25Positive : coveredOperaCollaboration25 true false false false true = true := rfl
example : coveredOperaCollaboration25 true false false false true = true := rfl
example : coveredOperaCollaboration25 false true false false false = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市锡剧保护传承条例».Extra25
