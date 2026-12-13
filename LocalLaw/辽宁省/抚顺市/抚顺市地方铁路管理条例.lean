import Std

/- 《抚顺市地方铁路管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128617aec2097
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市地方铁路管理条例»

/- 原文
第十三条　地方铁路运输、运营企业应当建立健全专业技术及安全教育培训制度。
地方铁路管理机构应当对地方铁路运输、运营企业安全教育和铁路行业特有技术工种培训工作进行组织、监督和指导。
地方铁路行业特有技术工种从业人员应当依照国家的有关规定，取得职业资格证书和特种作业操作资格证书后方可上岗作业。
-/

/- 第三款从业人员资质。对地方铁路行业特有技术工种，在国家规定下上岗须同时取得两种资格证书 -/
def railOccupationalCredentials (vocationalCertificate operationsCertificate : Bool) : Bool :=
  vocationalCertificate && operationsCertificate

theorem railOccupationalCredentials_requirements (vocationalCertificate operationsCertificate : Bool)
    (h : operationsCertificate = false) : railOccupationalCredentials vocationalCertificate operationsCertificate = false := by
  simp [railOccupationalCredentials, h]

example : railOccupationalCredentials true true = true := by decide
example : railOccupationalCredentials true false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市地方铁路管理条例»
