import Std

/- 《大连市教育督导条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280301d544a4
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市教育督导条例»

/- 原文
第十条　教育督导分为综合督导、专项督导和随访督导。
综合督导是有计划地对被督导单位进行的全面、系统的督导。
专项督导是有计划地对被督导单位进行的单项或者几项内容的督导。
随访督导是根据实际情况，对被督导单位进行的不定期督导。
-/

/- 综合督导与专项督导的定义要件。对综合督导和专项督导分别核对计划性及范围 -/
def comprehensiveSupervision (planned comprehensive systematic : Bool) : Bool :=
  planned && comprehensive && systematic

def specialSupervision (planned : Bool) (topics : Nat) : Bool :=
  planned && decide (0 < topics)

theorem noPlanBlocksPlannedSupervision (comprehensive systematic : Bool) (topics : Nat) :
    comprehensiveSupervision false comprehensive systematic = false ∧
    specialSupervision false topics = false := ⟨rfl, rfl⟩

example : comprehensiveSupervision true true true = true := rfl
example : comprehensiveSupervision true true false = false := rfl
example : specialSupervision true 2 = true := rfl
example : specialSupervision true 0 = false := rfl

/- 原文
第二十一条　督学执行教育督导公务时玩忽职守、徇私舞弊、滥用职权的，由其主管部门给予批评教育或者行政处分；情节严重的，由任免机关免去其督学职务。
-/

/- 所列三类失职行为与免职条件。任免机关免去督学职务的条件包括执行教育督导公务时存在列举行为且情节严重 -/
def dismissalCondition (onDuty neglect favoritism abuse serious : Bool) : Bool :=
  serious && onDuty && (neglect || favoritism || abuse)

theorem dismissalRequiresSeriousness (onDuty neglect favoritism abuse : Bool) :
    dismissalCondition onDuty neglect favoritism abuse false = false := rfl

example : dismissalCondition true false true false true = true := rfl
example : dismissalCondition false true false false true = false := rfl

end LocalLaw.«辽宁省».«大连市».«大连市教育督导条例»
