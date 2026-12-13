import Std

/- 《日照市文物保护条例》
日照市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
-/

namespace LocalLaw.«山东省».«日照市».«日照市文物保护条例»

/- 原文
第三条　在本市行政区域内，下列文物依法受保护：
（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑和石刻、壁画；
（二）与重大历史事件、革命运动或者著名人物有关的，以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑；
（三）历史上各时代珍贵的艺术品、工艺美术品；
（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿、图书资料和影音像资料等；
（五）反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物；
（六）法律、法规规定的其他文物。
具有科学价值的古脊椎动物化石和古人类化石同文物一样受保护。
-/

/- 珍贵艺术品保护。本市行政区域内各时代的珍贵艺术品依法受保护。 -/
def protectedArtworkApplies (withinCity preciousArtwork : Bool) : Bool :=
  withinCity && preciousArtwork

theorem protectedArtwork (withinCity preciousArtwork : Bool) (h : protectedArtworkApplies withinCity preciousArtwork = true) : preciousArtwork = true := by
  cases withinCity <;> cases preciousArtwork <;> simp_all [protectedArtworkApplies]

example : protectedArtworkApplies true true = true := by decide
example : protectedArtworkApplies true false = false := by decide

/- 原文
第十四条　在文物保护单位的保护范围内，禁止下列行为:
（一）擅自设置户外广告设施、修建构筑物或者栽植移植大型乔木；
（二）修建人造景点；
（三）存放易燃、易爆、有毒、有腐蚀性、有放射性等危害文物安全的物品；
（四）擅自进行爆破、钻探、挖掘等作业；
（五）建窑、取土、采石、开矿、毁林、排污、深翻土地；
（六）进行与文物保护无关的其他建设工程；
（七）其他可能影响文物保护单位安全及其环境的行为。
-/

/- 保护范围内修建人造景点。文物保护单位保护范围内禁止修建人造景点。 -/
def artificialAttractionProhibitedApplies (insideProtectionBoundary buildsArtificialAttraction : Bool) : Bool :=
  insideProtectionBoundary && buildsArtificialAttraction

theorem artificialAttractionProhibited (insideProtectionBoundary buildsArtificialAttraction : Bool) (h : artificialAttractionProhibitedApplies insideProtectionBoundary buildsArtificialAttraction = true) : buildsArtificialAttraction = true := by
  cases insideProtectionBoundary <;> cases buildsArtificialAttraction <;> simp_all [artificialAttractionProhibitedApplies]

example : artificialAttractionProhibitedApplies true true = true := by decide
example : artificialAttractionProhibitedApplies true false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市文物保护条例»
