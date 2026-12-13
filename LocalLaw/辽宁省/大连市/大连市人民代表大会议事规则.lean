import Std

/- 《大连市人民代表大会议事规则》
大连市人民代表大会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市人民代表大会议事规则»

/- 原文
第四十九条　市人民代表大会会议选举的具体办法，由主席团提出，交由各代表团讨论，大会全体会议通过。
-/

/- 会议选举具体办法的制定程序。主席团提出后各代表团讨论，最后由大会全体会议通过 -/
inductive MethodStep where
  | submitByPresidium | discussByDelegations | adoptInPlenary
  deriving DecidableEq

def followsMethodProcedure (steps : List MethodStep) : Bool :=
  decide (steps = [.submitByPresidium, .discussByDelegations, .adoptInPlenary])

theorem discussionAloneInsufficient :
    followsMethodProcedure [.submitByPresidium, .discussByDelegations] = false := by decide

example : followsMethodProcedure [.submitByPresidium, .discussByDelegations, .adoptInPlenary] = true := by decide
example : followsMethodProcedure [.discussByDelegations, .submitByPresidium, .adoptInPlenary] = false := by decide

/- 原文
第五十一条　市人民代表大会会议期间，市人民代表大会常务委员会组成人员、专门委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长提出辞职的，由大会主席团将其辞职请求交由各代表团审议后，提请大会全体会议决定是否接受辞职；大会闭会期间提出辞职的，由市人民代表大会常务委员会决定是否接受辞职，市人民代表大会常务委员会决定接受辞职后，报市人民代表大会备案。市人民检察院检察长的辞职，须报经省人民检察院检察长提请省人民代表大会常务委员会批准。
-/

/- 列举职务的辞职决定程序及市检察长批准条件。开会时经各代表团审议后全体会议决定，闭会时由市人大常委会决定，接受后报大会备案，市检察长另须履行省级报批 -/
inductive ResignationStep where
  | presidiumRefersToDelegations | plenaryDecides | standingCommitteeDecides
  | fileWithAssembly | provincialChiefRequestsApproval
  deriving DecidableEq

def resignationSteps (inSession accepted chiefProcurator : Bool) : List ResignationStep :=
  (if inSession then [.presidiumRefersToDelegations, .plenaryDecides]
   else [.standingCommitteeDecides] ++ (if accepted then [.fileWithAssembly] else [])) ++
  (if accepted && chiefProcurator then [.provincialChiefRequestsApproval] else [])

theorem chiefProcuratorRequiresAdditionalApproval :
    resignationSteps false true true =
      [.standingCommitteeDecides, .fileWithAssembly, .provincialChiefRequestsApproval] := rfl

example : resignationSteps true true false = [.presidiumRefersToDelegations, .plenaryDecides] := by decide
example : resignationSteps false false false ≠ [.standingCommitteeDecides, .fileWithAssembly] := by decide

end LocalLaw.«辽宁省».«大连市».«大连市人民代表大会议事规则»
