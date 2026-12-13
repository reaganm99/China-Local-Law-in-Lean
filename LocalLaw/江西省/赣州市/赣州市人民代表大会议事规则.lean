import Std

/- 《赣州市人民代表大会议事规则》
赣州市人民代表大会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市人民代表大会议事规则»

/- 原文
第二条　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持严格依法办事，按照民主集中制的原则议事。
-/

/- 依法议事与民主集中制。严格依法办事和按照民主集中制原则议事均为本条要求。 -/
def deliberationRequirements (lawfulProceedings democraticCentralism : Bool) : Bool :=
  lawfulProceedings && democraticCentralism

theorem deliberationRequirementsRequiresLawfulProceedings (democraticCentralism : Bool) : deliberationRequirements false democraticCentralism = false := rfl

example : deliberationRequirements true true = true := rfl
example : deliberationRequirements true false = false := rfl

/- 原文
第十六条　市人民代表大会会议设立秘书处。秘书处由秘书长和副秘书长若干人组成。
秘书处在秘书长领导下，办理主席团交付的事项和处理会议日常事务工作。副秘书长协助秘书长工作。
秘书处设立有关工作机构，负责大会的有关具体工作。
-/

/- 大会秘书处办理事项。秘书处在秘书长领导下办理主席团交付事项和处理会议日常事务。 -/
def secretariatWork (underSecretaryGeneral presidiumAssignments routineMeetingBusiness : Bool) : Bool :=
  underSecretaryGeneral && presidiumAssignments && routineMeetingBusiness

theorem secretariatWorkRequiresUnderSecretaryGeneral (presidiumAssignments routineMeetingBusiness : Bool) : secretariatWork false presidiumAssignments routineMeetingBusiness = false := rfl

example : secretariatWork true true true = true := rfl
example : secretariatWork false true true = false := rfl

/- 原文
第二十二条　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
-/

/- 会议电子化及远程履职便利。会议运用现代信息技术推进文件资料电子化，并通过网络视频等方式为代表履职提供便利和服务。 -/
def digitalMeetingSupport (electronicMaterials remoteService : Bool) : Bool :=
  electronicMaterials && remoteService

theorem digitalMeetingSupportRequiresElectronicMaterials (remoteService : Bool) : digitalMeetingSupport false remoteService = false := rfl

example : digitalMeetingSupport true true = true := rfl
example : digitalMeetingSupport true false = false := rfl

end LocalLaw.«江西省».«赣州市».«赣州市人民代表大会议事规则»
