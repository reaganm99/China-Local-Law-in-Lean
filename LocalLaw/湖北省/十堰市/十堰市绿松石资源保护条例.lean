import Std

/- 《十堰市绿松石资源保护条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市绿松石资源保护条例»

/- 原文
第十二条　禁止任何单位和个人实施以下行为：
（一）未经批准、擅自开采绿松石资源，持其他矿种勘查许可证、以采代探绿松石资源，持其他矿种采矿许可证、实际开采绿松石资源，利用工程建设、爆破、采石、取土等活动开采绿松石资源；
（二）为非法开采绿松石资源提供加工、运输、仓储等协助行为，为非法开采绿松石资源及其协助行为提供土地、经营场所、设施、工具、水电等条件；
（三）进入依法设立的矿区范围内私挖、盗采、擅自捡拾绿松石原矿；
（四）盗窃、哄抢绿松石矿区企业的矿产品，破坏采矿设施，扰乱作业区生产秩序和矿山工作秩序；
（五）法律法规禁止的其他相关行为。
-/

/- 第一项。未经批准擅自开采绿松石属于禁止行为。 -/
def prohibitedUnapprovedExtraction (extracted approved : Bool) : Bool :=
  extracted && !approved

theorem unapprovedExtractionProhibited :
    prohibitedUnapprovedExtraction true false = true := by decide

example : prohibitedUnapprovedExtraction true false = true := by decide
example : prohibitedUnapprovedExtraction false false = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市绿松石资源保护条例»
